import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:safe_allergy/features/home/domain/entities/resource_entity.dart';
import 'package:safe_allergy/features/home/presentation/blocs/resource_bloc.dart';
import 'package:safe_allergy/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

class LatestTipsSection extends StatefulWidget {
  const LatestTipsSection({super.key});

  @override
  State<LatestTipsSection> createState() => _LatestTipsSectionState();
}

class _LatestTipsSectionState extends State<LatestTipsSection> {
  bool _isExpanded = true;

  Future<void> _openUrl(String url) async {
    final uri = Uri.tryParse(url);
    if (uri != null && await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                _isExpanded = !_isExpanded;
              });
            },
            behavior: HitTestBehavior.opaque,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  l10n.latestTips,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                Icon(
                  _isExpanded
                      ? Icons.keyboard_arrow_up_rounded
                      : Icons.keyboard_arrow_down_rounded,
                  color: const Color(0xFF10C44B),
                  size: 28,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          BlocBuilder<ResourceBloc, ResourceState>(
            builder: (context, state) {
              if (state is ResourceLoading || state is ResourceInitial) {
                return const Center(
                  child: Padding(
                    padding: EdgeInsets.all(20.0),
                    child: CircularProgressIndicator(),
                  ),
                );
              }
              if (state is ResourceError) {
                return const Center(child: Text('Error loading tips'));
              }
              if (state is ResourceLoaded) {
                final resources = state.resources;
                if (resources.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Text(
                        l10n.noResources,
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ),
                  );
                }

                final displayResources = _isExpanded 
                    ? (resources.toList()..shuffle()).take(3).toList() 
                    : <ResourceEntity>[];

                return Column(
                  children: displayResources
                      .map((resource) => Padding(
                            padding: const EdgeInsets.only(bottom: 12.0),
                            child: _ResourceCard(
                              resource: resource,
                              onTap: () => _openUrl(resource.url),
                            ),
                          ))
                      .toList(),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }
}

class _ResourceCard extends StatelessWidget {
  final ResourceEntity resource;
  final VoidCallback onTap;

  const _ResourceCard({required this.resource, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.02),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            if (resource.imageUrl != null && resource.imageUrl!.isNotEmpty)
              CachedNetworkImage(
                imageUrl: resource.imageUrl!,
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  height: 120,
                  color: Colors.grey.shade100,
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  height: 120,
                  color: Colors.grey.shade100,
                  child: const Icon(Icons.article_outlined,
                      size: 40, color: Colors.grey),
                ),
              )
            else
              Container(
                height: 120,
                color: Colors.grey.shade100,
                width: double.infinity,
                child: const Icon(Icons.article_outlined,
                    size: 40, color: Colors.grey),
              ),
            // Content
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.education,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.5,
                      color: Color(0xFF10C44B),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    resource.title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    resource.description,
                    style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Text(
                        l10n.readArticle,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 4),
                      const Icon(Icons.arrow_forward, size: 16),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
