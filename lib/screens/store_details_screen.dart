import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:safe_allergy/features/home/domain/entities/store_entity.dart';
import 'package:safe_allergy/features/home/domain/entities/menu_item_entity.dart';
import '../services/firestore_service.dart';
import '../services/saved_service.dart';

class StoreDetailsScreen extends StatefulWidget {
  final StoreEntity store;
  const StoreDetailsScreen({super.key, required this.store});

  @override
  State<StoreDetailsScreen> createState() => _StoreDetailsScreenState();
}

class _StoreDetailsScreenState extends State<StoreDetailsScreen> {
  final FirestoreService _firestoreService = FirestoreService();
  static const _primary = Color(0xFF13EC5B);
  static const _lightBg = Color(0xFFF9FAFB);
  late Stream<List<MenuItemEntity>> _menuStream;
  bool _isAddressesExpanded = false;
  bool _isSaved = false;

  @override
  void initState() {
    super.initState();
    _menuStream = _firestoreService.getMenuItems(widget.store.id);
    _checkIfSaved();
    // Expand by default if addresses < 3
    if ((widget.store.addresses?.length ?? 0) < 3) {
      _isAddressesExpanded = true;
    }
  }

  Future<void> _checkIfSaved() async {
    final saved = await SavedService.isStoreSaved(widget.store.title);
    if (mounted) {
      setState(() => _isSaved = saved);
    }
  }

  Future<void> _toggleSave() async {
    final r = SavedStore(
      title: widget.store.title,
      description: widget.store.description ?? "",
      rating: widget.store.rating,
    );
    await SavedService.toggleStore(r);
    _checkIfSaved();
  }

  Future<void> _launchUrl(String url, {LaunchMode mode = LaunchMode.platformDefault}) async {
    final uri = Uri.tryParse(url);
    if (uri != null && await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: mode);
    }
  }

  void _shareStore() {
    final addressesText = widget.store.addresses?.map((a) => a.description).join(', ') ?? "";
    final shareText = '${widget.store.title}\n'
        '${widget.store.description ?? ""}\n'
        '$addressesText\n'
        '${widget.store.phone ?? ""}';
    final box = context.findRenderObject() as RenderBox?;
    SharePlus.instance.share(
      ShareParams(
        text: shareText.trim(),
        sharePositionOrigin: box != null ? box.localToGlobal(Offset.zero) & box.size : null,
      ),
    );
  }

  IconData _getSocialIcon(String key) {
    switch (key.toLowerCase()) {
      case 'facebook':
        return Icons.facebook;
      case 'instagram':
        return Icons.camera_alt;
      case 'youtube':
        return Icons.play_circle_fill;
      case 'tiktok':
        return Icons.music_note;
      default:
        return Icons.language;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          // Collapsible Header Image
          SliverAppBar(
            expandedHeight: 280.0,
            floating: false,
            pinned: true,
            elevation: 0,
            backgroundColor: Colors.white,
            leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircleAvatar(
                backgroundColor: Colors.white,
                child: IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black, size: 20),
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ),
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: IconButton(
                    icon: Icon(
                      _isSaved ? Icons.favorite : Icons.favorite_border,
                      color: _isSaved ? _primary : Colors.black,
                      size: 20,
                    ),
                    onPressed: _toggleSave,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: IconButton(
                    icon: const Icon(Icons.share_outlined, color: Colors.black, size: 20),
                    onPressed: _shareStore,
                  ),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: widget.store.imageUrl != null
                  ? Image.network(
                      widget.store.imageUrl!,
                      fit: BoxFit.cover,
                    )
                  : Container(
                      color: Colors.grey.shade200,
                      child: Icon(Icons.storefront, size: 80, color: Colors.grey.shade400),
                    ),
            ),
          ),

          // Store Information
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title and Verified Badge
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.store.title,
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  
                  // Description
                  Text(
                    widget.store.description ?? 
                    'نحن نقدم تجربة طعام إيطالية أصيلة مع التركيز الكامل على السلامة الغذائية. جميع مكوناتنا عضوية ويتم تحضيرها في بيئة خالية تماماً من مسببات الحساسية الشائعة لضمان سلامتك وراحتك.',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.grey.shade700,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Address
                  if (widget.store.addresses != null && widget.store.addresses!.isNotEmpty)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: () {
                            setState(() {
                              _isAddressesExpanded = !_isAddressesExpanded;
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Row(
                              children: [
                                Text(
                                  l10n.branchesAddresses,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Spacer(),
                                Icon(
                                  _isAddressesExpanded
                                      ? Icons.keyboard_arrow_up
                                      : Icons.keyboard_arrow_down,
                                  color: Colors.grey.shade600,
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (_isAddressesExpanded) ...[
                          const SizedBox(height: 12),
                          ...widget.store.addresses!.map((address) => Padding(
                            padding: const EdgeInsets.only(bottom: 12.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(Icons.location_on, color: _primary, size: 24),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(top: 2.0),
                                    child: Text(
                                      address.description,
                                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                IconButton(
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(),
                                  icon: const Icon(Icons.directions, color: Colors.blue, size: 26),
                                  onPressed: () {
                                    final destination = '${address.latitude},${address.longitude}';
                                    _launchUrl(
                                      'https://www.google.com/maps/dir/?api=1&destination=${Uri.encodeComponent(destination)}',
                                      mode: LaunchMode.externalApplication,
                                    );
                                  },
                                )
                              ],
                            ),
                          )),
                        ],
                      ],
                    ),
                  const SizedBox(height: 16),

                  // Phone
                  InkWell(
                    onTap: widget.store.phone != null 
                        ? () => _launchUrl('tel:${widget.store.phone}')
                        : null,
                    borderRadius: BorderRadius.circular(8),
                    child: _buildIconRow(
                      Icons.phone,
                      widget.store.phone ?? '6789 345 12 966+',
                      _primary,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Social Media
                  if (widget.store.socialLinks != null && widget.store.socialLinks!.isNotEmpty) ...[
                    Row(
                      children: [
                        Text(
                          l10n.followUs,
                          style: TextStyle(color: Colors.grey.shade500, fontWeight: FontWeight.bold),
                        ),
                        const Spacer(),
                        ...widget.store.socialLinks!.entries.map((entry) => Padding(
                          padding: const EdgeInsets.only(left: 12.0),
                          child: InkWell(
                            onTap: () => _launchUrl(entry.value, mode: LaunchMode.externalApplication),
                            borderRadius: BorderRadius.circular(20),
                            child: _buildSocialIcon(_getSocialIcon(entry.key)),
                          ),
                        )),
                      ],
                    ),
                    const SizedBox(height: 24),
                  ],

                  // Directions removed
                ],
              ),
            ),
          ),

          // Divider
          const SliverToBoxAdapter(
            child: Divider(thickness: 8, color: _lightBg),
          ),

          // Menu Section Header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Text(
                    l10n.documentedSafeItems,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: _primary.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: StreamBuilder<List<MenuItemEntity>>(
                      stream: _menuStream,
                      builder: (context, snapshot) {
                        final count = snapshot.data?.length ?? 0;
                        return Text(
                          l10n.verifiedItemsCount(count),
                          style: const TextStyle(
                            color: Color(0xFF0DAB41),
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        );
                      }
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Menu Items List
          StreamBuilder<List<MenuItemEntity>>(
            stream: _menuStream,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const SliverToBoxAdapter(
                  child: Center(child: Padding(
                    padding: EdgeInsets.all(40.0),
                    child: CircularProgressIndicator(),
                  )),
                );
              }
              final items = snapshot.data ?? [];
              if (items.isEmpty) {
                return SliverToBoxAdapter(
                  child: Center(child: Padding(
                    padding: const EdgeInsets.all(40.0),
                    child: Text(
                      l10n.noProducts,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  )),
                );
              }

              return SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      return _buildMenuItemCard(l10n, items[index]);
                    },
                    childCount: items.length,
                  ),
                ),
              );
            },
          ),

          // Bottom Spacing
          const SliverToBoxAdapter(child: SizedBox(height: 40)),
        ],
      ),
    );
  }

  Widget _buildIconRow(IconData icon, String text, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }

  Widget _buildSocialIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: _lightBg,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Icon(icon, color: Colors.blueGrey.shade700, size: 20),
    );
  }

  Widget _buildMenuItemCard(AppLocalizations l10n, MenuItemEntity item) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Right: Item Image (First in Row = Right in RTL)
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: item.imageUrl != null
                  ? DecorationImage(
                      image: NetworkImage(item.imageUrl!),
                      fit: BoxFit.cover,
                    )
                  : null,
              color: _lightBg,
            ),
            child: item.imageUrl == null
                ? Icon(Icons.restaurant, color: Colors.grey.shade300)
                : null,
          ),
          const SizedBox(width: 16),
          // Middle: Text Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.description,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade500,
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    l10n.safeForAllergy,
                    style: const TextStyle(
                      color: Color(0xFF0DAB41),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Left: Safety Check (Last in Row = Left in RTL)
          const Icon(Icons.check_circle, color: _primary, size: 24),
        ],
      ),
    );
  }
}
