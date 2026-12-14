import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show RendererBinding;

import 'clips_page.dart';
import 'creator_page.dart';
import 'fav_button.dart';
import 'icons.dart';
import 'player_page.dart';
import 'store.dart';
import 'theme.dart';
import 'videos.dart';
import 'l10n.dart';

/// Карточка ролика в списке. Имя канала ведёт на страницу креатора, если [showChannel] включён.
/// Внизу превью — шкала просмотра, как на YouTube.
class VideoCard extends StatelessWidget {
  const VideoCard(this.v, {super.key, this.showChannel = true, this.onTap, this.onChannel});
  final Video v;
  final bool showChannel;

  /// Замена обычным переходам по карточке и по имени канала — для списка под плеером.
  final VoidCallback? onTap, onChannel;

  @override
  Widget build(BuildContext context) {
    final placeholder = ColoredBox(
      color: cInk,
      child: Center(child: Icon(Icons.play_arrow_rounded, size: 56, color: cOnInk.withValues(alpha: 0.5))),
    );
    final card = Lift(
      child: Material(
        color: cCard,
        borderRadius: BorderRadius.circular(8),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap ?? () => openVideo(context, v),
          child: Padding(
            padding: EdgeInsets.all(8),
            // Метки и шкала меняются, пока карточка на экране: ролик посмотрели, сохранили из него слово.
            child: ListenableBuilder(listenable: store, builder: (context, _) => _body(context, placeholder)),
          ),
        ),
      ),
    );
    // Свой ролик без готовых субтитров — приглушённый: открыть его можно, но смотреть пока нечего.
    if (!v.mine) return card;
    return ListenableBuilder(
      listenable: store,
      builder: (_, _) => Opacity(opacity: store.myVideo(v.id)?.status == SubsStatus.ready ? 1 : 0.55, child: card),
    );
  }

  Widget _body(BuildContext context, Widget placeholder) {
    // У своего ролика — состояние субтитров. Уровень показан в подписи сложности под названием.
    final tag = v.mine ? (store.myVideo(v.id)?.status.label ?? '') : '';
    final progress = store.progressOf(v);
    final words = store.wordCount(v.id);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: AspectRatio(
            aspectRatio: 16 / 9,
            child: Stack(
              fit: StackFit.expand,
              children: [
                if (v.tiktok)
                  ClipCover(v)
                else
                  Image.network(
                    'https://i.ytimg.com/vi/${v.id}/hqdefault.jpg',
                    fit: BoxFit.cover,
                    webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
                    errorBuilder: (_, _, _) => placeholder,
                  ),
                if (tag.isNotEmpty) Positioned(left: 10, top: 10, child: VideoTag(tag, accent: true)),
                if (words > 0)
                  Positioned(
                    left: 10,
                    bottom: 10,
                    child: VideoTag('$words ${plural(words, 'слово', 'слова', 'слов')}', accent: true),
                  ),
                if (v.duration.isNotEmpty) Positioned(right: 10, bottom: 10, child: VideoTag(v.duration)),
                Positioned(top: 2, right: 2, child: StarOnCover(v.id)),
                if (progress > 0)
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: LinearProgressIndicator(
                      // Едва начатый ролик всё равно должен показать заметный кусочек шкалы.
                      value: progress < 0.03 ? 0.03 : progress,
                      minHeight: 4,
                      color: cViolet,
                      backgroundColor: cOnInk.withValues(alpha: 0.35),
                    ),
                  ),
              ],
            ),
          ),
        ),
        Padding(padding: EdgeInsets.fromLTRB(8, 12, 8, 8), child: _text(context)),
      ],
    );
  }

  Widget _text(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          v.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, height: 1.25, color: cText),
        ),
        if (v.mine)
          Padding(
            padding: EdgeInsets.symmetric(vertical: 4),
            child: Text(
              v.channel,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 13, color: cMuted),
            ),
          )
        else if (showChannel)
          Row(
            children: [
              Flexible(
                child: InkWell(
                  borderRadius: BorderRadius.circular(6),
                  onTap: onChannel ?? () => openCreator(context, v.channel),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CreatorAvatar(v.channel, size: 20),
                        SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            v.channel,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: cText),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              if (difficultyOf(v.level) != null) ...[
                Text(' · ', style: TextStyle(fontSize: 13, color: cMuted)),
                DifficultyLabel(v.level),
              ],
            ],
          )
        else if (difficultyOf(v.level) != null)
          Padding(padding: EdgeInsets.symmetric(vertical: 4), child: DifficultyLabel(v.level)),
      ],
    );
  }
}

class VideoTag extends StatelessWidget {
  const VideoTag(this.text, {super.key, this.accent = false});
  final String text;
  final bool accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: accent ? cViolet : cInk.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: accent ? cOnViolet : cOnInk),
      ),
    );
  }
}

/// Звёздочка ролика: ставит и снимает отметку, список отмеченных — на экране «Избранное».
class LikeButton extends StatelessWidget {
  const LikeButton(this.videoId, {super.key, this.pale = false});
  final String videoId;
  // Бледная звёздочка для строк списка, где она не должна спорить с названием.
  final bool pale;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final on = store.isLiked(videoId);
        return IconButton(
          tooltip: on ? ui('Убрать из избранного') : ui('Добавить в избранное'),
          isSelected: on,
          icon: Icon(KIcons.star, size: 22, color: pale ? cStarOff : cMuted),
          selectedIcon: Icon(Icons.star_rounded, size: 26, color: cStarOn),
          onPressed: () {
            final adding = !on;
            store.toggleLike(videoId);
            if (adding) flyToFav(context);
          },
        );
      },
    );
  }
}

/// Звёздочка на обложке: на десктопе появляется при наведении на карточку, на телефоне видна всегда.
/// Поставленная звёздочка остаётся видна и без наведения.
class StarOnCover extends StatelessWidget {
  const StarOnCover(this.id, {super.key});
  final String id;

  @override
  Widget build(BuildContext context) {
    final hovered = HoverInfo.of(context);
    final hasMouse = RendererBinding.instance.mouseTracker.mouseIsConnected;
    return ListenableBuilder(
      listenable: store,
      builder: (_, _) {
        final show = hovered || !hasMouse || store.isLiked(id);
        return Padding(
          padding: EdgeInsets.all(4),
          child: AnimatedOpacity(
            duration: Duration(milliseconds: 120),
            opacity: show ? 1 : 0,
            child: IgnorePointer(
              ignoring: !show,
              child: DecoratedBox(
                decoration: BoxDecoration(color: cBg.withValues(alpha: 0.85), shape: BoxShape.circle),
                child: LikeButton(id),
              ),
            ),
          ),
        );
      },
    );
  }
}
