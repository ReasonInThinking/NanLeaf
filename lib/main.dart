import 'dart:convert';
import 'dart:io';
import 'dart:ui';
import 'dart:math' as math;
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/rendering.dart';


void main() => runApp(const NanLeafApp());

class GreenhouseAtmosphere {
  final String name;
  final Color bg;
  final Color surface;
  final Color surfaceHigh;
  final Color codeBg;
  final Color leafTint;
  final Color textMain;
  final Color textDim;
  final bool isLight;

  Color get hairline => isLight ? Colors.black : Colors.white;

  const GreenhouseAtmosphere({
    required this.name,
    required this.bg,
    required this.surface,
    required this.surfaceHigh,
    required this.codeBg,
    required this.leafTint,
    required this.textMain,
    required this.textDim,
    this.isLight = false,
  });
}


class LeafTheme {
  static const List<GreenhouseAtmosphere> atmospheres = [
    GreenhouseAtmosphere(
      name: 'Ночной мох',
      bg: Color(0xFF0B0E0D),
      surface: Color(0xFF121715),
      surfaceHigh: Color(0xFF18201D),
      codeBg: Color(0xFF0D1110),
      leafTint: Color(0xFF5E9E82),
      textMain: Color(0xFFC1CBC6),
      textDim: Color(0xFF6B7B74),
    ),



    GreenhouseAtmosphere(
      name: 'Сумеречный сланец',
      bg: Color(0xFF0B0E14),
      surface: Color(0xFF121722),
      surfaceHigh: Color(0xFF18202E),
      codeBg: Color(0xFF0D111A),
      leafTint: Color(0xFF5A98C4),
      textMain: Color(0xFFD6DFEB),
      textDim: Color(0xFF6D7E96),
    ),
    GreenhouseAtmosphere(
      name: 'Северный графит',
      bg: Color(0xFF121316),
      surface: Color(0xFF1A1C21),
      surfaceHigh: Color(0xFF24272E),
      codeBg: Color(0xFF141519),
      leafTint: Color(0xFFE07A5F),
      textMain: Color(0xFFBCC0C8), // спокойный дымчато-серый без режущего контраста
      textDim: Color(0xFF767B86),
    ),
    GreenhouseAtmosphere(
      name: 'Белый шёлк',
      bg: Color(0xFFF4F6F8),
      surface: Color(0xFFFFFFFF),
      surfaceHigh: Color(0xFFE8ECEF),
      codeBg: Color(0xFFEDF1F5),
      leafTint: Color(0xFF1F7A5A),
      textMain: Color(0xFF161B19),
      textDim: Color(0xFF606D68),
      isLight: true,
    ),

    GreenhouseAtmosphere(
      name: 'Новогодняя сказка',
      bg: Color(0xFFF3F5F7),
      surface: Color(0xFFFFFFFF),
      surfaceHigh: Color(0xFFEAECEF),
      codeBg: Color(0xFFF0F2F5),
      leafTint: Color(0xFFC0392B),
      textMain: Color(0xFF1D2124),
      textDim: Color(0xFF606870),
      isLight: true,
    ),





  ];

  static const Color bg = Color(0xFF0A0D0C);
  static const Color surface = Color(0xFF111615);
  static const Color surfaceHigh = Color(0xFF171E1C);
  static const Color codeBg = Color(0xFF0C100F);
  static const Color accentLeaf = Color(0xFF52A882);
  static const Color textMain = Color(0xFFD4DDD9);
  static const Color textDim = Color(0xFF6B7C75);

  static const List<Color> palette = <Color>[
    Color(0xFF52A882), // Мята листа
    Color(0xFFC49245), // Тёплый янтарь
    Color(0xFF4E97B8), // Утренняя роса
    Color(0xFF8C7CC4), // Лаванда
    Color(0xFFC27263), // Терракота
    Color(0xFF499E93), // Нефрит
    Color(0xFFB5708E), // Шиповник
    Color(0xFF7CA354), // Оливковый лист
    Color(0xFF6383BF), // Василёк
    Color(0xFFBA844C), // Охра
    Color(0xFF569BB0), // Морской бриз
    Color(0xFF9E77B2), // Вереск
    Color(0xFF55A36E), // Хвоя
    Color(0xFFB87654), // Корица
    Color(0xFF5A8BB5), // Сизый
    Color(0xFF9CA152), // Шафран
    Color(0xFF7682BE), // Барвинок
    Color(0xFF4D9985), // Эвкалипт
    Color(0xFFBA6E75), // Брусника
    Color(0xFF699E89), // Шалфей
    Color(0xFF9278AB), // Слива
    Color(0xFFB38D52), // Пшеница
    Color(0xFF4E94A8), // Лагуна
    Color(0xFF849E5E), // Мох
    Color(0xFFBF6D88), // Пион
    Color(0xFF4C9E9E), // Бирюза
    Color(0xFFC28258), // Абрикос
    Color(0xFF6C88C2), // Цикорий
    Color(0xFF64A66A), // Папоротник
    Color(0xFFA874A8), // Орхидея
    Color(0xFFB59B4E), // Мёд
    Color(0xFF5492AD), // Фьорд
    Color(0xFFBD746C), // Коралл
    Color(0xFF4F9E78), // Базилик
    Color(0xFF8278BE), // Ирис
    Color(0xFFB8885C), // Миндаль
    Color(0xFF5B9994), // Полынь
    Color(0xFFB06E98), // Мальва
    Color(0xFF8EA156), // Липа
    Color(0xFF5F84B0), // Сланец
    Color(0xFFC27B5E), // Персик
    Color(0xFF4A998E), // Селадон
    Color(0xFF9B76B8), // Аметист
    Color(0xFF73A162), // Тимьян
    Color(0xFFB8707D), // Клюква
    Color(0xFF5296A3), // Аквамарин
    Color(0xFFAD9356), // Лён
    Color(0xFF7A80B8), // Люпин
    Color(0xFF5EA37C), // Мелисса
    Color(0xFFB57C68), // Глина
  ];



  static Color colorForCategory(String category, List<String> allCategories) {
    if (category == 'Все') return accentLeaf;
    final idx = allCategories.indexOf(category);
    final safeIdx = idx >= 0 ? idx : category.length;
    return palette[(safeIdx * 3) % palette.length];
  }
}

void playSound(String name) {
  final file = '/usr/share/sounds/freedesktop/stereo/$name.oga';
  Process.run('paplay', <String>['--volume=34000', file])
      .catchError((_) => ProcessResult(0, 0, '', ''));
}

void openUrlInBrowser(String rawUrl) {
  var url = rawUrl.trim();
  if (!url.startsWith('http://') && !url.startsWith('https://')) {
    url = 'https://$url';
  }
  Process.run('xdg-open', <String>[url])
      .catchError((_) => ProcessResult(0, 0, '', ''));
}


class NanLeafApp extends StatelessWidget {
  const NanLeafApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData.dark();
    return MaterialApp(
      title: 'NanLeaf',
      debugShowCheckedModeBanner: false,
      theme: base.copyWith(
        scaffoldBackgroundColor: LeafTheme.bg,
        textTheme: base.textTheme.apply(
          fontFamily: 'Inter',
          fontFamilyFallback: const ['Ubuntu', 'Noto Sans', 'sans-serif'],
          bodyColor: LeafTheme.textMain,
          displayColor: LeafTheme.textMain,
        ),
      ),
      home: const LeafGardenScreen(),
    );
  }
}



final RegExp inlineTagRegex = RegExp(
  r'(?:^|(?<=[\s(\[{"\x27]))#([A-Za-zА-Яа-яЁё0-9_-]{1,32})',
);

class LeafNote {
  String id;
  String title;
  String body;
  String category;
  String emoji;
  int updatedAt;
  bool isPinned;

  LeafNote({
    required this.id,
    required this.title,
    required this.body,
    this.category = 'Без категории',
    this.emoji = '🍃',
    int? updatedAt,
    this.isPinned = false,
  }) : updatedAt = updatedAt ?? DateTime.now().millisecondsSinceEpoch;



  bool get hasCode => body.contains('```');

  List<String> get tags {
    final textWithoutCode =
        body.replaceAll(RegExp(r'```[\s\(\S\)]*?```'), ' ');
    final combined = '$title\n$textWithoutCode';
    final found = <String>{};
    for (final m in inlineTagRegex.allMatches(combined)) {
      final tag = m.group(1);
      if (tag != null && tag.isNotEmpty) {
        found.add('#${tag.toLowerCase()}');
      }
    }
    return found.toList();
  }

  String get contentSignature {
    final norm = '${title.trim()}|${body.trim()}|${category.trim()}';
    return base64Encode(utf8.encode(norm));
  }

  String get plainPreview {
    final cleaned = body
        .replaceAll(RegExp(r'```[\s\(\S\)]*?```'), ' [код] ')
        .replaceAll(RegExp(r':::sketch[\s\S]*?:::'), ' [🎨 скетч] ')
        .replaceAll(RegExp(r'!\[[^\]]*\]\([^)]+\)'), ' [🖼️ картинка] ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    return cleaned.isEmpty ? 'Пустой лист...' : cleaned;
  }



  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'body': body,
        'category': category,
        'emoji': emoji,
        'updatedAt': updatedAt,
        'isPinned': isPinned,
      };

  factory LeafNote.fromJson(Map<String, dynamic> json) {
    return LeafNote(
      id: json['id']?.toString() ??
          DateTime.now().microsecondsSinceEpoch.toString(),
      title: (json['title'] ?? 'Без названия').toString(),
      body: (json['body'] ?? json['text'] ?? '').toString(),
      category: (json['category'] ?? 'Без категории').toString(),
      emoji: (json['emoji'] ?? '🍃').toString(),
      updatedAt: json['updatedAt'] is int
          ? json['updatedAt'] as int
          : DateTime.now().millisecondsSinceEpoch,
      isPinned: json['isPinned'] == true,
    );
  }
}

class ContentSegment {
  final bool isCode;
  final bool isSketch;
  final bool isImage;
  final bool isTable;
  final String language;
  final String imageAlt;
  final String content;
  final int startOffset;
  final int endOffset;

  ContentSegment({
    this.isCode = false,
    this.isSketch = false,
    this.isImage = false,
    this.isTable = false,
    this.language = '',
    this.imageAlt = '',
    required this.content,
    this.startOffset = 0,
    this.endOffset = 0,
  });
}

List<ContentSegment> parseContentSegments(String body) {
  final segments = <ContentSegment>[];
  final regex = RegExp(
    r'```([a-zA-Z0-9_+-]*)\n([\s\(\S\)]*?)```|:::sketch\s*\n([\s\S]*?)\n:::|:::table\s*\n([\s\S]*?)\n:::|!\[([^\]]*)\]\(([^)]+)\)',
    multiLine: true,
  );
  int lastEnd = 0;

  for (final match in regex.allMatches(body)) {
    if (match.start > lastEnd) {
      final textPart = body.substring(lastEnd, match.start).trim();
      if (textPart.isNotEmpty) {
        segments.add(ContentSegment(isCode: false, content: textPart));
      }
    }
    if (match.group(3) != null) {
      segments.add(ContentSegment(
        isSketch: true,
        content: (match.group(3) ?? '').trim(),
        startOffset: match.start,
        endOffset: match.end,
      ));
    } else if (match.group(4) != null) {
      segments.add(ContentSegment(
        isTable: true,
        content: (match.group(4) ?? '').trim(),
        startOffset: match.start,
        endOffset: match.end,
      ));
    } else if (match.group(6) != null) {
      segments.add(ContentSegment(
        isImage: true,
        imageAlt: (match.group(5) ?? '').trim(),
        content: (match.group(6) ?? '').trim(),
        startOffset: match.start,
        endOffset: match.end,
      ));
    } else {
      segments.add(ContentSegment(
        isCode: true,
        language: (match.group(1) ?? '').trim(),
        content: (match.group(2) ?? '').trimRight(),
      ));
    }
    lastEnd = match.end;
  }

  if (lastEnd < body.length) {
    final tail = body.substring(lastEnd).trim();
    if (tail.isNotEmpty) {
      segments.add(ContentSegment(isCode: false, content: tail));
    }
  }

  if (segments.isEmpty && body.trim().isNotEmpty) {
    segments.add(ContentSegment(isCode: false, content: body.trim()));
  }

  return segments;
}



TextSpan buildTextWithTagsSpan(
  String line,
  TextStyle baseStyle,
  Color tagColor,
  void Function(String tag) onTagTap, {
  void Function(String fragment)? onTitleLinkTap,
}) {
  final combinedRegex = RegExp(
    r'\[([^\]]+)\]\((https?://[^\s)]+)\)'
    r'|(https?://[^\s)\]]+)'
    r'|(?:^|(?<=[\s(\[{"\x27]))#([A-Za-zА-Яа-яЁё0-9_-]{1,32})'
    r'|\*\*([^\*\n]+?)\*\*'
    r'|~([^~\n]+?)~'
    r'|:svg:([A-Za-z0-9_-]+):',
  );



  final spans = <InlineSpan>[];
  int lastIndex = 0;

  void addPlainWithGlyphs(String segment) {
    if (segment.isEmpty) return;
    final icons = _LeafGardenScreenState._customSvgIcons;
    final buf = StringBuffer();
    final size = (baseStyle.fontSize ?? 16) * 1.15;

    for (final code in segment.runes) {
      if (code >= 0xE000 && code < 0xE000 + icons.length) {
        if (buf.isNotEmpty) {
          spans.add(TextSpan(text: buf.toString(), style: baseStyle));
          buf.clear();
        }
        spans.add(
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 1),
              child: SvgPicture.asset(
                icons[code - 0xE000],
                width: size,
                height: size,
                colorFilter: ColorFilter.mode(tagColor, BlendMode.srcIn),
              ),
            ),
          ),
        );
      } else {
        buf.writeCharCode(code);
      }
    }
    if (buf.isNotEmpty) {
      spans.add(TextSpan(text: buf.toString(), style: baseStyle));
    }
  }

  for (final m in combinedRegex.allMatches(line)) {
    if (m.start > lastIndex) {
      addPlainWithGlyphs(line.substring(lastIndex, m.start));
    }

    if (m.group(1) != null && m.group(2) != null) {
      final label = m.group(1)!;
      final url = m.group(2)!;
      spans.add(
        TextSpan(
          text: '🔗 $label',
          style: baseStyle.copyWith(
            color: const Color(0xFF6AB0D8),
            decoration: TextDecoration.underline,
            decorationColor: const Color(0xFF6AB0D8).withOpacity(0.55),
            fontWeight: FontWeight.w500,
          ),
          recognizer: TapGestureRecognizer()
            ..onTap = () => openUrlInBrowser(url),
        ),
      );
    } else if (m.group(3) != null) {
      final url = m.group(3)!;
      spans.add(
        TextSpan(
          text: url,
          style: baseStyle.copyWith(
            color: const Color(0xFF6AB0D8),
            decoration: TextDecoration.underline,
            decorationColor: const Color(0xFF6AB0D8).withOpacity(0.55),
          ),
          recognizer: TapGestureRecognizer()
            ..onTap = () => openUrlInBrowser(url),
        ),
      );
    } else if (m.group(4) != null) {
      final rawTag = '#${m.group(4)!.toLowerCase()}';
      final displayTag = '#${m.group(4)!}';
      spans.add(
        TextSpan(
          text: displayTag,
          style: baseStyle.copyWith(
            color: tagColor,
            fontWeight: FontWeight.w500,
          ),
          recognizer: TapGestureRecognizer()..onTap = () => onTagTap(rawTag),
        ),
      );
    } else if (m.group(5) != null) {
      final boldText = m.group(5)!;
      spans.add(
        TextSpan(
          text: boldText,
          style: baseStyle.copyWith(
            backgroundColor: tagColor.withOpacity(0.18),
            color: baseStyle.color,
          ),
        ),
      );
    } else if (m.group(6) != null) {
      final fragment = m.group(6)!;
      final onTap =
          onTitleLinkTap == null ? null : () => onTitleLinkTap(fragment);
      spans.add(
        WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: Padding(
            padding: const EdgeInsets.only(right: 4),
            child: MouseRegion(
              cursor: onTap == null
                  ? SystemMouseCursors.basic
                  : SystemMouseCursors.click,
              child: GestureDetector(
                onTap: onTap,
                child: Icon(
                  Icons.auto_stories_outlined,
                  size: (baseStyle.fontSize ?? 16) * 0.92,
                  color: tagColor,
                ),
              ),
            ),
          ),
        ),
      );
      spans.add(
        TextSpan(
          text: fragment,
          style: baseStyle.copyWith(
            color: tagColor,
            fontWeight: FontWeight.w600,
            decoration: TextDecoration.underline,
            decorationColor: tagColor.withOpacity(0.55),
            decorationStyle: TextDecorationStyle.dotted,
          ),
          recognizer:
              onTap == null ? null : (TapGestureRecognizer()..onTap = onTap),
        ),
      );
    } else if (m.group(7) != null) {
      final iconName = m.group(7)!;
      final iconSize = (baseStyle.fontSize ?? 16) * 1.15;
      spans.add(
        WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 2),
            child: SvgPicture.asset(
              'assets/svg/$iconName.svg',
              width: iconSize,
              height: iconSize,
              colorFilter: ColorFilter.mode(tagColor, BlendMode.srcIn),
            ),
          ),
        ),
      );
    }

    lastIndex = m.end;
  }

  if (lastIndex < line.length) {
    addPlainWithGlyphs(line.substring(lastIndex));
  }

  return TextSpan(children: spans, style: baseStyle);
}


TextSpan buildHighlightedCodeSpan(String code, String language,
    {bool isLight = false}) {
  final lang = language.toLowerCase();
  final baseStyle = TextStyle(
    fontFamily: 'JetBrains Mono',
    fontFamilyFallback: const [
      'Fira Code',
      'Ubuntu Mono',
      'DejaVu Sans Mono',
      'monospace',
    ],
    fontSize: 15.5,
    height: 1.55,
    letterSpacing: 0.2,
    color: isLight ? const Color(0xFF232C28) : const Color(0xFFD0DDD7),
  );

  final commentStyle = baseStyle.copyWith(
    color: isLight ? const Color(0xFF7A8781) : const Color(0xFF637870),
    fontStyle: FontStyle.italic,
  );
  final stringStyle = baseStyle.copyWith(
      color: isLight ? const Color(0xFF9C6615) : const Color(0xFFD9B26F));
  final keywordStyle = baseStyle.copyWith(
    color: isLight ? const Color(0xFF1D5BB8) : const Color(0xFF8AB4F8),
    fontWeight: FontWeight.w600,
  );

  final numberStyle = baseStyle.copyWith(
      color: isLight ? const Color(0xFFB54730) : const Color(0xFFE08E79));
  final typeStyle = baseStyle.copyWith(
      color: isLight ? const Color(0xFF1E7A5B) : const Color(0xFF6EC4A7));


  const keywords = <String>{
    'import', 'export', 'from', 'as', 'class', 'struct', 'enum', 'interface',
    'void', 'int', 'double', 'float', 'bool', 'string', 'var', 'let', 'const',
    'final', 'static', 'public', 'private', 'protected', 'extends', 'implements',
    'return', 'if', 'else', 'elif', 'switch', 'case', 'default', 'break',
    'continue', 'for', 'while', 'do', 'in', 'of', 'try', 'catch', 'finally',
    'throw', 'async', 'await', 'yield', 'def', 'func', 'fn', 'function',
    'new', 'this', 'super', 'self', 'package', 'use', 'mod', 'pub', 'mut',
    'select', 'where', 'insert', 'update', 'delete', 'create', 'table',
    'sudo', 'echo', 'cd', 'ls', 'mkdir', 'rm', 'cp', 'mv', 'chmod', 'git',
    'flutter', 'dart', 'python', 'pip', 'npm', 'node', 'docker', 'apt',
  };

  const literals = <String>{
    'true', 'false', 'null', 'nil', 'none', 'True', 'False', 'None', 'undefined'
  };

  final commentPattern = (lang == 'python' ||
          lang == 'py' ||
          lang == 'bash' ||
          lang == 'sh' ||
          lang == 'yaml' ||
          lang == 'yml')
      ? r'#[^\n]*'
      : r'//[^\n]*|/\*[\s\S]*?\*/|#[^\n]*';

  final tokenRegex = RegExp(
    '($commentPattern)'
    r'|("(?:\\.|[^"\\])*"|\x27(?:\\.|[^\x27\\])*\x27|`[\s\S]*?`)'
    r'|\b(\d+(?:\.\d+)?)\b'
    r'|\b([A-Za-z_][A-Za-z0-9_]*)\b',
  );

  final spans = <TextSpan>[];
  int lastIndex = 0;

  for (final m in tokenRegex.allMatches(code)) {
    if (m.start > lastIndex) {
      spans.add(
          TextSpan(text: code.substring(lastIndex, m.start), style: baseStyle));
    }
    final token = m.group(0)!;
    if (m.group(1) != null) {
      spans.add(TextSpan(text: token, style: commentStyle));
    } else if (m.group(2) != null) {
      spans.add(TextSpan(text: token, style: stringStyle));
    } else if (m.group(3) != null) {
      spans.add(TextSpan(text: token, style: numberStyle));
    } else if (m.group(4) != null) {
      if (keywords.contains(token)) {
        spans.add(TextSpan(text: token, style: keywordStyle));
      } else if (literals.contains(token)) {
        spans.add(TextSpan(text: token, style: numberStyle));
      } else if (token[0].toUpperCase() == token[0] && token[0] != '_') {
        spans.add(TextSpan(text: token, style: typeStyle));
      } else {
        spans.add(TextSpan(text: token, style: baseStyle));
      }
    }
    lastIndex = m.end;
  }

  if (lastIndex < code.length) {
    spans.add(TextSpan(text: code.substring(lastIndex), style: baseStyle));
  }

  return TextSpan(children: spans, style: baseStyle);
}








class LeafVideoEmbed {
  final String platform;
  final String embedUrl;
  final String originalUrl;

  const LeafVideoEmbed({
    required this.platform,
    required this.embedUrl,
    required this.originalUrl,
  });

  static const _localVideoExts = ['.mp4', '.mkv', '.webm', '.mov', '.avi'];

  static bool isLocalVideoPath(String path) {
    final lower = path.trim().toLowerCase();
    return _localVideoExts.any((ext) => lower.endsWith(ext));
  }

  static LeafVideoEmbed? tryParse(String rawLine) {
    final text = rawLine.trim();
    if (text.isEmpty) return null;

    if (text.startsWith('file://') && isLocalVideoPath(text)) {
      return LeafVideoEmbed(
        platform: 'Локальное видео',
        embedUrl: text,
        originalUrl: Uri.decodeFull(text.replaceFirst('file://', '')),
      );
    }
    if (text.startsWith('/') && isLocalVideoPath(text)) {
      return LeafVideoEmbed(
        platform: 'Локальное видео',
        embedUrl: Uri.file(text).toString(),
        originalUrl: text,
      );
    }

    if (!text.startsWith('http://') && !text.startsWith('https://')) {
      return null;
    }
    if (text.contains(' ')) return null;

    final uri = Uri.tryParse(text);
    if (uri == null) return null;
    final host = uri.host.toLowerCase().replaceFirst('www.', '');

    // 1. YouTube
    if (host == 'youtu.be' && uri.pathSegments.isNotEmpty) {
      final id = uri.pathSegments.first;
      return LeafVideoEmbed(
        platform: 'YouTube',
        embedUrl: Uri.https('www.youtube.com', '/embed/$id', {'autoplay': '1'})
            .toString(),
        originalUrl: text,
      );
    }
    if (host == 'youtube.com' || host == 'https://youtube.com') {
      String? id = uri.queryParameters['v'];
      if (id == null &&
          uri.pathSegments.length >= 2 &&
          (uri.pathSegments[0] == 'shorts' ||
              uri.pathSegments[0] == 'embed' ||
              uri.pathSegments[0] == 'live')) {
        id = uri.pathSegments[1];
      }
      if (id != null && id.isNotEmpty) {
        return LeafVideoEmbed(
          platform: 'YouTube',
          embedUrl:
              Uri.https('www.youtube.com', '/embed/$id', {'autoplay': '1'})
                  .toString(),
          originalUrl: text,
        );
      }
    }

    // 2. Rutube
    if (host == 'rutube.ru') {
      final idx = uri.pathSegments.indexOf('video');
      if (idx != -1 && idx + 1 < uri.pathSegments.length) {
        final id = uri.pathSegments[idx + 1];
        if (id.isNotEmpty && id != 'private') {
          return LeafVideoEmbed(
            platform: 'Rutube',
            embedUrl: Uri.https('rutube.ru', '/play/embed/$id').toString(),
            originalUrl: text,
          );
        }
      }
    }

    // 3. ВКонтакте (VK Видео)
    if (host == 'vk.com' || host == 'vkvideo.ru' || host == 'https://vk.com') {
      final match = RegExp(r'video(-?\d+)_(\d+)').firstMatch(uri.path);
      if (match != null) {
        final oid = match.group(1)!;
        final id = match.group(2)!;
        return LeafVideoEmbed(
          platform: 'ВКонтакте',
          embedUrl: Uri.https('vk.com', '/video_ext.php', {
            'oid': oid,
            'id': id,
            'hd': '2',
            'autoplay': '1',
          }).toString(),
          originalUrl: text,
        );
      }
    }

    // 4. Одноклассники (OK.ru)
    if (host == 'ok.ru' || host == 'm.ok.ru') {
      final idx = uri.pathSegments.indexOf('video');
      if (idx != -1 && idx + 1 < uri.pathSegments.length) {
        final id = uri.pathSegments[idx + 1];
        if (id.isNotEmpty) {
          return LeafVideoEmbed(
            platform: 'Одноклассники',
            embedUrl:
                Uri.https('ok.ru', '/videoembed/$id', {'autoplay': '1'})
                    .toString(),
            originalUrl: text,
          );
        }
      }
    }

    return null;
  }
}



class InlineLeafVideoPlayer extends StatefulWidget {
  final LeafVideoEmbed embed;
  final Color accent;
  final Color surfaceBg;
  final Color textMain;
  final Color textDim;

  const InlineLeafVideoPlayer({
    super.key,
    required this.embed,
    required this.accent,
    required this.surfaceBg,
    required this.textMain,
    required this.textDim,
  });

  @override
  State<InlineLeafVideoPlayer> createState() => _InlineLeafVideoPlayerState();
}

class _InlineLeafVideoPlayerState extends State<InlineLeafVideoPlayer> {
  static const MethodChannel _channel = MethodChannel('nan_leaf/window');
  bool _copied = false;

  void _openVideo() {
    final isVk = widget.embed.platform == 'ВКонтакте';
    _channel.invokeMethod('showVideo', {
      'url': isVk ? widget.embed.embedUrl : widget.embed.originalUrl,
      'title': 'NanLeaf — ${widget.embed.platform}',
      'inApp': isVk,
    });
  }


  Future<void> _copyLink() async {
    await Clipboard.setData(ClipboardData(text: widget.embed.originalUrl));
    if (!mounted) return;
    setState(() => _copied = true);
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }


  @override
  Widget build(BuildContext context) {
    final isLocal = widget.embed.platform == 'Локальное видео';
    final displayTitle = isLocal
        ? widget.embed.originalUrl.split('/').last
        : widget.embed.originalUrl;

    final hexAccent =
        '#${widget.accent.value.toRadixString(16).substring(2).padLeft(6, '0')}';

    final videoBadgeSvg = '''
<svg xmlns="http://w3.org" viewBox="0 0 64 46" width="64" height="46">
  <rect x="2" y="3" width="60" height="40" rx="10" fill="$hexAccent" fill-opacity="0.14" stroke="$hexAccent" stroke-opacity="0.45" stroke-width="1.8"/>
  <line x1="11" y1="3" x2="11" y2="43" stroke="$hexAccent" stroke-opacity="0.28" stroke-width="1.4"/>
  <line x1="53" y1="3" x2="53" y2="43" stroke="$hexAccent" stroke-opacity="0.28" stroke-width="1.4"/>
  <circle cx="6.5" cy="12" r="1.4" fill="$hexAccent" fill-opacity="0.55"/>
  <circle cx="6.5" cy="23" r="1.4" fill="$hexAccent" fill-opacity="0.55"/>
  <circle cx="6.5" cy="34" r="1.4" fill="$hexAccent" fill-opacity="0.55"/>
  <circle cx="57.5" cy="12" r="1.4" fill="$hexAccent" fill-opacity="0.55"/>
  <circle cx="57.5" cy="23" r="1.4" fill="$hexAccent" fill-opacity="0.55"/>
  <circle cx="57.5" cy="34" r="1.4" fill="$hexAccent" fill-opacity="0.55"/>
  <polygon points="27,15 41,23 27,31" fill="$hexAccent"/>
</svg>
''';

    return Align(
      alignment: Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 490),
        child: Container(
          margin: const EdgeInsets.only(bottom: 14),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          decoration: BoxDecoration(
            color: widget.surfaceBg,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: widget.accent.withOpacity(0.28),
              width: 1.1,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: _openVideo,
                    child: Row(
                      children: [
                        SvgPicture.string(
                          videoBadgeSvg,
                          width: 58,
                          height: 42,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                isLocal
                                    ? 'ВИДЕОФАЙЛ'
                                    : 'ВИДЕО · ${widget.embed.platform.toUpperCase()}',
                                style: TextStyle(
                                  fontSize: 11,
                                  letterSpacing: 0.9,
                                  fontWeight: FontWeight.w700,
                                  color: widget.accent.withOpacity(0.9),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                displayTitle,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w500,
                                  color: widget.textMain,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Tooltip(
                message: _copied
                    ? 'Скопировано'
                    : (isLocal ? 'Скопировать путь' : 'Скопировать ссылку'),
                child: InkWell(
                  borderRadius: BorderRadius.circular(9),
                  onTap: _copyLink,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                    decoration: BoxDecoration(
                      color: widget.accent.withOpacity(_copied ? 0.22 : 0.11),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _copied
                              ? Icons.check_rounded
                              : Icons.content_copy_rounded,
                          size: 15,
                          color: widget.accent,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          _copied ? 'Готово' : 'Копия',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: widget.accent,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}












class BotanicalCanvasPainter extends CustomPainter {
  final Color tint;
  BotanicalCanvasPainter({this.tint = LeafTheme.accentLeaf});

  @override
  void paint(Canvas canvas, Size size) {
    final veinPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..color = tint.withOpacity(0.09);

    final stemPath = Path()
      ..moveTo(size.width * 0.92, size.height)
      ..quadraticBezierTo(
        size.width * 0.78,
        size.height * 0.55,
        size.width * 0.96,
        size.height * 0.08,
      );
    canvas.drawPath(stemPath, veinPaint);

    for (int i = 1; i <= 5; i++) {
      final t = i / 6.0;
      final startX = size.width * (0.85 + 0.08 * math.sin(t * math.pi));
      final startY = size.height * (1.0 - t * 0.85);
      final branch = Path()
        ..moveTo(startX, startY)
        ..quadraticBezierTo(
          startX - 110 * (1 - t * 0.3),
          startY - 40,
          startX - 220 * (1 - t * 0.25),
          startY - 120,
        );
      canvas.drawPath(branch, veinPaint);
    }

    final sporePaint = Paint()..color = tint.withOpacity(0.08);
    const step = 48.0;
    for (double x = 32; x < size.width; x += step) {
      for (double y = 32; y < size.height; y += step) {
        if (((x.toInt() + y.toInt()) % 3) == 0) {
          canvas.drawCircle(Offset(x, y), 1.1, sporePaint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant BotanicalCanvasPainter oldDelegate) =>
      oldDelegate.tint != tint;
}

class FallingLeafArtPainter extends CustomPainter {
  final Color accent;
  FallingLeafArtPainter({required this.accent});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final haloPaint = Paint()..color = accent.withOpacity(0.12);
    canvas.drawCircle(Offset(w * 0.5, h * 0.52), w * 0.36, haloPaint);

    final leafFill = Paint()
      ..style = PaintingStyle.fill
      ..color = accent.withOpacity(0.24);
    final leafStroke = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round
      ..color = accent;

    final leafPath = Path()
      ..moveTo(w * 0.28, h * 0.68)
      ..quadraticBezierTo(w * 0.25, h * 0.28, w * 0.72, h * 0.24)
      ..quadraticBezierTo(w * 0.75, h * 0.64, w * 0.28, h * 0.68)
      ..close();

    canvas.drawPath(leafPath, leafFill);
    canvas.drawPath(leafPath, leafStroke);

    final veinPath = Path()
      ..moveTo(w * 0.22, h * 0.75)
      ..quadraticBezierTo(w * 0.48, h * 0.48, w * 0.68, h * 0.28);
    canvas.drawPath(veinPath, leafStroke);

    final subVein1 = Path()
      ..moveTo(w * 0.42, h * 0.54)
      ..lineTo(w * 0.38, h * 0.39);
    final subVein2 = Path()
      ..moveTo(w * 0.52, h * 0.44)
      ..lineTo(w * 0.63, h * 0.47);
    canvas.drawPath(subVein1, leafStroke..strokeWidth = 1.3);
    canvas.drawPath(subVein2, leafStroke);

    final dotPaint = Paint()..color = accent.withOpacity(0.5);
    canvas.drawCircle(Offset(w * 0.76, h * 0.72), 2.2, dotPaint);
    canvas.drawCircle(Offset(w * 0.22, h * 0.32), 1.8, dotPaint);
  }

  @override
  bool shouldRepaint(covariant FallingLeafArtPainter oldDelegate) =>
      oldDelegate.accent != accent;
}



enum SketchTool { pen, line, arrow, rect, circle, text, move, eraser }


class SketchStroke {
  final SketchTool tool;
  final int colorIndex; // 0 = адаптивный основной цвет темы, 1..10 = цветные маркеры
  final double width;
  final List<Offset> points;
  final String text;

  SketchStroke({
    required this.tool,
    required this.colorIndex,
    required this.width,
    required this.points,
    this.text = '',
  });

  Map<String, dynamic> toJson() => {
        't': tool.index,
        'c': colorIndex,
        'w': double.parse(width.toStringAsFixed(1)),
        if (text.isNotEmpty) 'txt': text,
        'p': points
            .map((pt) => [
                  double.parse(pt.dx.toStringAsFixed(1)),
                  double.parse(pt.dy.toStringAsFixed(1)),
                ])
            .toList(),
      };

  factory SketchStroke.fromJson(Map<String, dynamic> json) {
    final toolIdx = (json['t'] is int) ? json['t'] as int : 0;
    final rawPts = (json['p'] as List<dynamic>? ?? []);
    return SketchStroke(
      tool: SketchTool.values[toolIdx.clamp(0, SketchTool.values.length - 1)],
      colorIndex: (json['c'] is int) ? json['c'] as int : 0,
      width: (json['w'] is num) ? (json['w'] as num).toDouble() : 2.6,
      text: (json['txt'] ?? '').toString(),
      points: rawPts
          .whereType<List>()
          .where((pair) => pair.length >= 2)
          .map((pair) => Offset(
                (pair[0] as num).toDouble(),
                (pair[1] as num).toDouble(),
              ))
          .toList(),
    );
  }

  bool containsPoint(Offset pos) {
    if (points.isEmpty) return false;
    if (tool == SketchTool.text) {
      final p = points.first;
      final estW = (text.length * (8.0 + width * 1.1)).clamp(48.0, 420.0);
      final estH = (text.split('\n').length * (18.0 + width * 2.5)).clamp(28.0, 220.0);
      return Rect.fromLTWH(p.dx - 8, p.dy - 6, estW + 16, estH + 12).contains(pos);
    }
    if (tool == SketchTool.rect || tool == SketchTool.circle) {
      if (points.length < 2) return false;
      return Rect.fromPoints(points.first, points.last).inflate(12).contains(pos);
    }
    return points.any((pt) => (pt - pos).distance <= 16.0);
  }
}


class SketchData {
  final double height;
  final List<SketchStroke> strokes;

  SketchData({this.height = 280, required this.strokes});

  String encode() => jsonEncode({
        'h': height,
        's': strokes.map((s) => s.toJson()).toList(),
      });

  static SketchData decode(String raw) {
    try {
      final map = jsonDecode(raw.trim()) as Map<String, dynamic>;
      final h = (map['h'] is num) ? (map['h'] as num).toDouble() : 280.0;
      final list = (map['s'] as List<dynamic>? ?? [])
          .whereType<Map<String, dynamic>>()
          .map(SketchStroke.fromJson)
          .toList();
      return SketchData(height: h, strokes: list);
    } catch (_) {
      return SketchData(height: 280, strokes: []);
    }
  }
}


/// Палитра маркеров, которая сама подстраивается под светлую или тёмную тему
List<Color> getSketchPalette(GreenhouseAtmosphere atm) {
  final light = atm.isLight;
  return [
    atm.textMain, // 0: Основной (светлый мел в тёмной теме / графитовые чернила в светлой)
    atm.leafTint, // 1: Акцент текущей атмосферы
    light ? const Color(0xFF1E825C) : const Color(0xFF56C296), // 2: Мята
    light ? const Color(0xFFC47A1E) : const Color(0xFFE3A84F), // 3: Янтарь
    light ? const Color(0xFF2374AB) : const Color(0xFF63B3ED), // 4: Небесный
    light ? const Color(0xFF6E56CF) : const Color(0xFFA794F2), // 5: Лаванда
    light ? const Color(0xFFC94A3E) : const Color(0xFFE87A6E), // 6: Коралл
    light ? const Color(0xFF1F8A80) : const Color(0xFF52C7BC), // 7: Бирюза
    light ? const Color(0xFFB54878) : const Color(0xFFE07EA8), // 8: Шиповник
    light ? const Color(0xFF658B28) : const Color(0xFF9AC955), // 9: Олива
    light ? const Color(0xFF9E5A2B) : const Color(0xFFD48C59), // 10: Терракота
  ];
}

/// Двухпроходное сглаживание Чайкина для устранения дрожи руки и угловатости мыши
List<Offset> smoothStrokePoints(List<Offset> raw) {
  if (raw.length < 3) return raw;
  var pts = List<Offset>.from(raw);
  for (int pass = 0; pass < 2; pass++) {
    final next = <Offset>[pts.first];
    for (int i = 0; i < pts.length - 1; i++) {
      final p0 = pts[i];
      final p1 = pts[i + 1];
      next.add(Offset(0.75 * p0.dx + 0.25 * p1.dx, 0.75 * p0.dy + 0.25 * p1.dy));
      next.add(Offset(0.25 * p0.dx + 0.75 * p1.dx, 0.25 * p0.dy + 0.75 * p1.dy));
    }
    next.add(pts.last);
    pts = next;
  }
  return pts;
}



class SketchBoardPainter extends CustomPainter {
  final List<SketchStroke> strokes;
  final SketchStroke? activeStroke;
  final SketchStroke? selectedStroke;
  final GreenhouseAtmosphere atm;
  final bool showGrid;

  SketchBoardPainter({
    required this.strokes,
    required this.atm,
    this.activeStroke,
    this.selectedStroke,
    this.showGrid = true,
  });


  @override
  void paint(Canvas canvas, Size size) {
    if (showGrid) {
      final dotPaint = Paint()
        ..color = atm.hairline.withOpacity(atm.isLight ? 0.12 : 0.08);
      const step = 22.0;
      for (double x = 16; x < size.width - 8; x += step) {
        for (double y = 16; y < size.height - 8; y += step) {
          canvas.drawCircle(Offset(x, y), 1.0, dotPaint);
        }
      }
    }

    final palette = getSketchPalette(atm);
    final allStrokes = [
      ...strokes,
      if (activeStroke != null) activeStroke!,
    ];

    for (final stroke in allStrokes) {
      if (stroke.points.isEmpty) continue;
      final color = palette[stroke.colorIndex.clamp(0, palette.length - 1)];
      final paint = Paint()
        ..color = color
        ..strokeWidth = stroke.width
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke;


      if (stroke.tool == SketchTool.text && stroke.text.isNotEmpty) {
        final fontSize = 19.0 + stroke.width * 3.2;
     
        final textPainter = TextPainter(
          text: TextSpan(
            text: stroke.text,
            style: TextStyle(
              color: color,
              fontSize: fontSize,
              fontWeight: FontWeight.w500,
              height: 1.35,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout(maxWidth: size.width - stroke.points.first.dx - 16);
        textPainter.paint(canvas, stroke.points.first);
        continue;
      }


      if (stroke.tool == SketchTool.pen) {
        if (stroke.points.length == 1) {
          canvas.drawCircle(
            stroke.points.first,
            stroke.width * 0.55,
            paint..style = PaintingStyle.fill,
          );
          continue;
        }
        final smooth = smoothStrokePoints(stroke.points);
        final path = Path()..moveTo(smooth.first.dx, smooth.first.dy);
        for (int i = 1; i < smooth.length - 1; i++) {
          final midX = (smooth[i].dx + smooth[i + 1].dx) / 2;
          final midY = (smooth[i].dy + smooth[i + 1].dy) / 2;
          path.quadraticBezierTo(smooth[i].dx, smooth[i].dy, midX, midY);
        }
        path.lineTo(smooth.last.dx, smooth.last.dy);
        canvas.drawPath(path, paint);
      } else if (stroke.points.length >= 2) {
        final p1 = stroke.points.first;
        final p2 = stroke.points.last;

        if (stroke.tool == SketchTool.line) {
          canvas.drawLine(p1, p2, paint);
        } else if (stroke.tool == SketchTool.arrow) {
          canvas.drawLine(p1, p2, paint);
          final angle = math.atan2(p2.dy - p1.dy, p2.dx - p1.dx);
          final headLen = 11.0 + stroke.width * 1.4;
          const spread = 0.44;
          final arrowPath = Path()
            ..moveTo(p2.dx, p2.dy)
            ..lineTo(
              p2.dx - headLen * math.cos(angle - spread),
              p2.dy - headLen * math.sin(angle - spread),
            )
            ..moveTo(p2.dx, p2.dy)
            ..lineTo(
              p2.dx - headLen * math.cos(angle + spread),
              p2.dy - headLen * math.sin(angle + spread),
            );
          canvas.drawPath(arrowPath, paint);
        } else if (stroke.tool == SketchTool.rect) {
          final rect = Rect.fromPoints(p1, p2);
          canvas.drawRRect(
            RRect.fromRectAndRadius(rect, const Radius.circular(8)),
            paint,
          );
        } else if (stroke.tool == SketchTool.circle) {
          final rect = Rect.fromPoints(p1, p2);
          canvas.drawOval(rect, paint);
        }
      }
    }

    if (selectedStroke != null && selectedStroke!.points.isNotEmpty) {
      Rect bounds;
      if (selectedStroke!.tool == SketchTool.text) {
        final p = selectedStroke!.points.first;
        final estW =
            (selectedStroke!.text.length * (8.0 + selectedStroke!.width * 1.1))
                .clamp(48.0, 420.0);
        final estH = (selectedStroke!.text.split('\n').length *
                (18.0 + selectedStroke!.width * 2.5))
            .clamp(28.0, 220.0);
        bounds = Rect.fromLTWH(p.dx - 6, p.dy - 4, estW + 12, estH + 8);
      } else {
        double minX = double.infinity, minY = double.infinity;
        double maxX = -double.infinity, maxY = -double.infinity;
        for (final pt in selectedStroke!.points) {
          if (pt.dx < minX) minX = pt.dx;
          if (pt.dy < minY) minY = pt.dy;
          if (pt.dx > maxX) maxX = pt.dx;
          if (pt.dy > maxY) maxY = pt.dy;
        }
        bounds = Rect.fromLTRB(minX - 8, minY - 8, maxX + 8, maxY + 8);
      }
      final selPaint = Paint()
        ..color = atm.leafTint.withOpacity(0.65)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.4;
      canvas.drawRRect(
        RRect.fromRectAndRadius(bounds, const Radius.circular(8)),
        selPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant SketchBoardPainter oldDelegate) => true;

}




class LeafGardenScreen extends StatefulWidget {
  const LeafGardenScreen({super.key});

  @override
  State<LeafGardenScreen> createState() => _LeafGardenScreenState();
}

class _LeafGardenScreenState extends State<LeafGardenScreen> {
  final TextEditingController _searchCtrl = TextEditingController();
  final FocusNode _mainSearchFocusNode = FocusNode();
  int _gardenSelectedIndex = -1;
  final Map<String, GlobalKey> _gardenCardKeys = {};
  DateTime? _ignoreEnterUntil;

  final ScrollController _tagScrollCtrl = ScrollController();
  final ScrollController _gardenScrollCtrl = ScrollController();
  final ScrollController _readerScrollCtrl = ScrollController();
  final TextEditingController _titleCtrl = TextEditingController();
  final _SvgRichTextController _bodyCtrl =
      _SvgRichTextController(svgPaths: _customSvgIcons);
  final List<_SvgRichTextController> _chunkCtrls = [];

  int _activeChunkIdx = 0;
  VoidCallback _syncChunksToBody = () {};
  bool _isReaderDrawerOpen = false;
  int _readerDrawerTab = 0;


  static const List<String> _customSvgIcons = [
    'assets/svg/bicycle.svg',
    'assets/svg/book-open-text.svg',
    'assets/svg/broom.svg',
    'assets/svg/calendar-check.svg',
    'assets/svg/chats-circle.svg',
    'assets/svg/cloud-arrow-down.svg',
    'assets/svg/coffee.svg',
    'assets/svg/copy.svg',
    'assets/svg/cursor-click.svg',
    'assets/svg/ghost.svg',
  ];

  Widget _buildNoteIconWidget(String rawIcon,
      {required double size, required Color color}) {
    if (rawIcon.startsWith('svg:')) {
      final assetPath = rawIcon.substring(4);
      return SvgPicture.asset(
        assetPath,
        width: size,
        height: size,
        colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      );
    }
    return Text(
      rawIcon,
      style: TextStyle(
        fontSize: size,
        color: color,
        height: 1.15,
      ),
    );
  }

  Widget _buildLinkAwareContextMenu(
    BuildContext context,
    EditableTextState editableTextState,
    String sourceLine,
  ) {
    final items = List<ContextMenuButtonItem>.of(
      editableTextState.contextMenuButtonItems,
    );

    final sel = editableTextState.textEditingValue.selection;
    final selectedText = sel.isValid && !sel.isCollapsed
        ? editableTextState.textEditingValue.text.substring(sel.start, sel.end)
        : '';

    String? foundUrl;
    final urlRegex = RegExp(r'https?://[^\s)\]]+');

    if (selectedText.isNotEmpty) {
      foundUrl = urlRegex.firstMatch(selectedText)?.group(0);
    }
    if (foundUrl == null) {
      final mdMatch = RegExp(r'\[([^\]]+)\]\((https?://[^\s)]+)\)')
          .firstMatch(sourceLine);
      foundUrl =
          mdMatch?.group(2) ?? urlRegex.firstMatch(sourceLine)?.group(0);
    }

    if (foundUrl != null) {
      final urlToCopy = foundUrl;
      items.insert(
        0,
        ContextMenuButtonItem(
          label: 'Копировать ссылку',
          onPressed: () {
            Clipboard.setData(ClipboardData(text: urlToCopy));
            ContextMenuController.removeAny();
            playSound('audio-volume-change');
          },
        ),
      );
    }

    return AdaptiveTextSelectionToolbar.buttonItems(
      anchors: editableTextState.contextMenuAnchors,
      buttonItems: items,
    );
  }


  void _adjustTableCellNumber({
    required int tableOccurrence,
    required int rowIndex,
    required int colIndex,
    required int delta,
  }) {
    final note = _activeNote;
    if (note == null) return;

    final tableRegex = RegExp(r':::table\s*\n([\s\S]*?)\n:::', multiLine: true);
    final matches = tableRegex.allMatches(note.body).toList();
    if (tableOccurrence < 0 || tableOccurrence >= matches.length) return;

    final match = matches[tableOccurrence];
    final innerLines = match.group(1)!.split('\n');
    if (rowIndex < 0 || rowIndex >= innerLines.length) return;

    final cells = innerLines[rowIndex].split('|');
    if (colIndex < 0 || colIndex >= cells.length) return;

    final m = RegExp(
      r'^([^A-Za-zА-Яа-яЁё\d\-]*?)(-?\d+)([^A-Za-zА-Яа-яЁё\d]*)$',
    ).firstMatch(cells[colIndex]);
    if (m == null) return;

    final prefix = m.group(1)!;
    final currentVal = int.parse(m.group(2)!);
    final suffix = m.group(3)!;
    cells[colIndex] = '$prefix${currentVal + delta}$suffix';

    innerLines[rowIndex] = cells.join('|');
    final replacement = ':::table\n${innerLines.join('\n')}\n:::';
    final updatedBody =
        note.body.replaceRange(match.start, match.end, replacement);

    setState(() {
      note.body = updatedBody;
      _bodyCtrl.text = updatedBody;
    });
    _saveData();
    playSound('audio-volume-change');
  }


  bool _wrapSelectionWithTilde() {
    TextEditingController? fieldCtrl;
    final focusCtx = FocusManager.instance.primaryFocus?.context;
    if (focusCtx != null) {
      final editable = focusCtx.widget is EditableText
          ? focusCtx.widget as EditableText
          : focusCtx.findAncestorWidgetOfExactType<EditableText>();
      fieldCtrl = editable?.controller;
    }

    if (fieldCtrl == null) {
      if (_chunkCtrls.isNotEmpty) {
        final safeIdx = _activeChunkIdx.clamp(0, _chunkCtrls.length - 1);
        fieldCtrl = _chunkCtrls[safeIdx];
      } else {
        fieldCtrl = _bodyCtrl;
      }
    }


    final text = fieldCtrl.text;
    final sel = fieldCtrl.selection;
    final start = sel.isValid ? sel.start.clamp(0, text.length) : text.length;
    final end = sel.isValid ? sel.end.clamp(0, text.length) : text.length;

    if (start == end) {
      fieldCtrl.value = TextEditingValue(
        text: text.replaceRange(start, end, '~~'),
        selection: TextSelection.collapsed(offset: start + 1),
      );
    } else {
      final selected = text.substring(start, end);
      final wrapped = '~$selected~';
      fieldCtrl.value = TextEditingValue(
        text: text.replaceRange(start, end, wrapped),
        selection: TextSelection.collapsed(offset: start + wrapped.length),
      );
    }

    _syncChunksToBody();
    return true;
  }


  void _smoothScrollBy(double delta) {
    final ctrl = _activeNote == null ? _gardenScrollCtrl : _readerScrollCtrl;
    if (!ctrl.hasClients) return;
    final target = (ctrl.offset + delta).clamp(
      0.0,
      ctrl.position.maxScrollExtent,
    );
    ctrl.animateTo(
      target,
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
    );
  }


  List<LeafNote> _notes = [];
  List<String> _categories = [
    'Все',
    'Код и сниппеты',
    'Архитектура',
    'Идеи',
    'Шпаргалки',
  ];


  String _selectedCategory = 'Все';
  String? _selectedTag;
  int _tagShuffleSeed = DateTime.now().millisecondsSinceEpoch;
  String _searchQuery = '';
  LeafNote? _activeNote;
  bool _isEditing = false;
  String? _copiedCodeBlock;
  bool _isZenMode = false;
  int _atmosphereIndex = 0;
  double _fontScale = 1.0;
  double _gardenScale = 1.0;

  void _setUnifiedScale(double nextScale) {
    final clamped =
        ((nextScale.clamp(1.0, 1.70)) * 100).round() / 100;
    if (clamped == _fontScale && clamped == _gardenScale) return;
    setState(() {
      _fontScale = clamped;
      _gardenScale = clamped;
    });
    playSound('audio-volume-change');
    _saveData();
  }

  void _changeFontScale(double delta) => _setUnifiedScale(_fontScale + delta);

  void _changeGardenScale(double delta) => _setUnifiedScale(_gardenScale + delta);

  void _handleCtrlWheel(PointerSignalEvent event) {
    if (event is! PointerScrollEvent) return;
    if (!HardwareKeyboard.instance.isControlPressed) return;
    final dy = event.scrollDelta.dy;
    if (dy == 0) return;
    _setUnifiedScale(_fontScale + (dy < 0 ? 0.05 : -0.05));
  }




  GreenhouseAtmosphere get _atm =>
      LeafTheme.atmospheres[_atmosphereIndex % LeafTheme.atmospheres.length];

  String get _storagePath {
    final home = Platform.environment['HOME'] ?? '.';
    return '$home/.nan_leaf.json';
  }

  List<String> get _allTags {
    final counts = <String, int>{};
    for (final note in _notes) {
      if (_selectedCategory != 'Все' && note.category != _selectedCategory) {
        continue;
      }
      for (final tag in note.tags) {
        counts[tag] = (counts[tag] ?? 0) + 1;
      }
    }
    final list = counts.keys.toList()
      ..shuffle(math.Random(_tagShuffleSeed));
    return list;
  }


  List<LeafNote> get _visibleNotes {
    final rawQ = _searchQuery.trim();
    final globalMatch = RegExp(
      r'^(?:global|глобал)(?:\s+(.*))?$',
      caseSensitive: false,
    ).firstMatch(rawQ);
    final isGlobalOverride = globalMatch != null;
    final q = (isGlobalOverride ? (globalMatch.group(1) ?? '') : rawQ)
        .trim()
        .toLowerCase();

    return _notes.where((note) {
      if (!isGlobalOverride &&
          _selectedCategory != 'Все' &&
          note.category != _selectedCategory) {
        return false;
      }
      if (_selectedTag != null && !note.tags.contains(_selectedTag)) {
        return false;
      }
      if (q.isEmpty) return true;
      if (q.startsWith('#')) {
        return note.tags.any((t) => t.contains(q)) ||
            note.body.toLowerCase().contains(q) ||
            note.title.toLowerCase().contains(q);
      }

      return note.title.toLowerCase().contains(q) ||
          note.body.toLowerCase().contains(q) ||
          note.category.toLowerCase().contains(q);
    }).toList()
      ..sort((a, b) {
        if (a.isPinned != b.isPinned) {
          return a.isPinned ? -1 : 1;
        }
        return b.updatedAt.compareTo(a.updatedAt);
      });
  }

  List<LeafNote> get _pinnedNotes =>
      _notes.where((n) => n.isPinned).toList();

  void _togglePinNote(LeafNote note) {
    setState(() {
      note.isPinned = !note.isPinned;
    });
    playSound('audio-volume-change');
    _saveData();
  }

  void _selectTagFilter(String? tag) {
    setState(() {
      if (_selectedTag == tag) {
        _selectedTag = null;
        _tagShuffleSeed = DateTime.now().millisecondsSinceEpoch;
      } else {
        _selectedTag = tag;
      }
      _activeNote = null;
      _tagShuffleSeed = DateTime.now().millisecondsSinceEpoch;
      _isEditing = false;
      _isZenMode = false;
    });
    playSound('audio-volume-change');
  }



  bool _isAltToolbarHintVisible = false;
  bool _isQuickSearchOpen = false;
  bool _isShortcutsHelpOpen = false;
  bool _isSketchBoardOpen = false;
  bool _isNewNoteDialogOpen = false;
  VoidCallback? _sketchUndoCallback;
  VoidCallback? _sketchRedoCallback;
  void Function(int index)? _sketchSelectToolCallback;
  void Function(int delta)? _searchMoveSelectionCallback;
  VoidCallback? _searchConfirmSelectionCallback;

  bool _onGlobalKeyEvent(KeyEvent event) {
    if (_ignoreEnterUntil != null &&
        DateTime.now().isBefore(_ignoreEnterUntil!) &&
        (event.physicalKey == PhysicalKeyboardKey.enter ||
            event.physicalKey == PhysicalKeyboardKey.numpadEnter)) {
      if (event is KeyUpEvent) {
        _ignoreEnterUntil = null;
      }
      return true;
    }

    final route = ModalRoute.of(context);
    final isModalDialogOpen = route != null && !route.isCurrent;
    if (isModalDialogOpen &&
        !_isQuickSearchOpen &&
        !_isSketchBoardOpen &&
        !_isSettingsModalOpen) {
      return false;
    }

    if (event.physicalKey == PhysicalKeyboardKey.altLeft ||
        event.physicalKey == PhysicalKeyboardKey.altRight) {
      final showHints = _isEditing &&
          !_isQuickSearchOpen &&
          !_isSketchBoardOpen &&
          (event is KeyDownEvent || event is KeyRepeatEvent);
      if (_isAltToolbarHintVisible != showHints) {
        setState(() => _isAltToolbarHintVisible = showHints);
      }
      return false;
    }

    if (event is! KeyDownEvent && event is! KeyRepeatEvent) return false;
    final ctrl = HardwareKeyboard.instance.isControlPressed;
    final alt = HardwareKeyboard.instance.isAltPressed;
    final shift = HardwareKeyboard.instance.isShiftPressed;

    if (!ctrl &&
        alt &&
        !shift &&
        event is KeyDownEvent &&
        event.physicalKey == PhysicalKeyboardKey.keyP &&
        !_isQuickSearchOpen &&
        !_isSketchBoardOpen) {
      _showSettingsModal();
      return true;
    }

    if (!ctrl &&
        alt &&
        !shift &&
        event is KeyDownEvent &&
        event.physicalKey == PhysicalKeyboardKey.slash) {
      if (_isEditing && _activeNote != null) {
        _toggleInlineTag();
        return true;
      }
      return false;
    }

    if (alt &&
        !ctrl &&
        !_isQuickSearchOpen &&
        !_isSketchBoardOpen &&
        _activeNote == null &&
        event is KeyDownEvent &&
        (event.physicalKey == PhysicalKeyboardKey.delete ||
            event.logicalKey == LogicalKeyboardKey.delete)) {
      if (_selectedCategory != 'Все' && _selectedCategory != 'Без категории') {
        _deleteCategory(_selectedCategory);
      }
      return true;
    }

    if (alt &&
        !ctrl &&
        !_isQuickSearchOpen &&
        !_isSketchBoardOpen &&
        _activeNote != null &&
        event is KeyDownEvent &&
        event.physicalKey == PhysicalKeyboardKey.keyM) {
      _showLeafEmojiPicker(_activeNote!, _atm.leafTint);
      return true;
    }

    if (_isEditing &&
        !_isQuickSearchOpen &&
        !_isSketchBoardOpen &&
        alt &&
        !ctrl &&
        event is KeyDownEvent) {
      final k = event.physicalKey;
      if (k == PhysicalKeyboardKey.digit1) {
        _toggleHeading(level: 1);
        return true;
      }

      if (k == PhysicalKeyboardKey.digit2) {
        _toggleHeading(level: 2);
        return true;
      }


      if (k == PhysicalKeyboardKey.digit3) {
        _toggleSelectedLinesList(numbered: false);
        return true;
      }

      if (k == PhysicalKeyboardKey.digit4) {
        _toggleSelectedLinesList(numbered: true);
        return true;
      }

      if (k == PhysicalKeyboardKey.digit5) {
        _insertLineSnippet('\n---\n');
        return true;
      }

      
      if (k == PhysicalKeyboardKey.digit6) {
        _toggleInlineMarker();
        return true;
      }

      if (k == PhysicalKeyboardKey.digit7) {
        _toggleCalloutBlock();
        return true;
      }
      if (k == PhysicalKeyboardKey.keyQ) {
        _toggleInlineTag();
        return true;
      }
      if (k == PhysicalKeyboardKey.keyW) {
        _insertLinkTemplate();
        return true;
      }
      if (k == PhysicalKeyboardKey.keyE) {
        _toggleCodeBlock();
        return true;
      }
      if (k == PhysicalKeyboardKey.keyR) {
        _pickAndInsertImage();
        return true;
      }
      if (k == PhysicalKeyboardKey.keyT) {
        _pickAndInsertVideo();
        return true;
      }
      if (k == PhysicalKeyboardKey.keyY) {
        _openSketchBoardDialog();
        return true;
      }
      if (k == PhysicalKeyboardKey.keyU) {
        _showEditorEmojiPicker(_atm.leafTint);
        return true;
      }
      if (k == PhysicalKeyboardKey.keyG) {
        _insertTableBlock();
        return true;
      }
      if (k == PhysicalKeyboardKey.keyF) {
        return _wrapSelectionWithTilde();
      }
    }


    if (_isQuickSearchOpen && event is KeyDownEvent) {
      final isShift = HardwareKeyboard.instance.isShiftPressed;
      if (event.physicalKey == PhysicalKeyboardKey.arrowDown ||
          (event.physicalKey == PhysicalKeyboardKey.tab && !isShift)) {
        _searchMoveSelectionCallback?.call(1);
        return true;
      }
      if (event.physicalKey == PhysicalKeyboardKey.arrowUp ||
          (event.physicalKey == PhysicalKeyboardKey.tab && isShift)) {
        _searchMoveSelectionCallback?.call(-1);
        return true;
      }
      if (event.physicalKey == PhysicalKeyboardKey.enter ||
          event.physicalKey == PhysicalKeyboardKey.numpadEnter) {
        _ignoreEnterUntil =
            DateTime.now().add(const Duration(milliseconds: 250));
        _searchConfirmSelectionCallback?.call();
        return true;
      }

    }

    if (!ctrl && !alt && !_isQuickSearchOpen && !_isEditing) {
      final primaryFocus = FocusManager.instance.primaryFocus;
      final isTypingInField =
          primaryFocus?.context?.widget is EditableText;
      if (!isTypingInField) {
        if (event is KeyDownEvent &&
            event.physicalKey == PhysicalKeyboardKey.backspace &&
            _activeNote != null &&
            !_isSketchBoardOpen &&
            !_isShortcutsHelpOpen) {
          _handleEscapeKey();
          return true;
        }
        
        if (event is KeyDownEvent &&
            event.physicalKey == PhysicalKeyboardKey.space &&
            !_isSketchBoardOpen &&
            !_isShortcutsHelpOpen) {
          final pinned = _notes.where((n) => n.isPinned).toList();
          if (pinned.isNotEmpty) {
            FocusManager.instance.primaryFocus?.unfocus();
            final curIdx = _activeNote == null
                ? -1
                : pinned.indexWhere((n) => n.id == _activeNote!.id);
            final nextIdx = curIdx < 0 ? 0 : (curIdx + 1) % pinned.length;
            _openNote(pinned[nextIdx], edit: false);
            return true;
          }
        }

        
        
        if (event.physicalKey == PhysicalKeyboardKey.arrowDown) {
          _smoothScrollBy(140);
          return true;
        }
        if (event.physicalKey == PhysicalKeyboardKey.arrowUp) {
          _smoothScrollBy(-140);
          return true;
        }
        if (event.physicalKey == PhysicalKeyboardKey.pageDown) {
          _smoothScrollBy(420);
          return true;
        }
        if (event.physicalKey == PhysicalKeyboardKey.pageUp) {
          _smoothScrollBy(-420);
          return true;
        }
      }
    }


    if (event is! KeyDownEvent) return false;

    if (alt && !_isQuickSearchOpen && _activeNote != null) {
      if (event.physicalKey == PhysicalKeyboardKey.arrowLeft) {
        _navigateAdjacentNote(-1);
        return true;
      }
      if (event.physicalKey == PhysicalKeyboardKey.arrowRight) {
        _navigateAdjacentNote(1);
        return true;
      }
    }
    
    if (alt && !_isQuickSearchOpen && !_isSketchBoardOpen && _activeNote != null) {
      if (event.physicalKey == PhysicalKeyboardKey.arrowUp ||
          event.physicalKey == PhysicalKeyboardKey.arrowDown) {
        final availableCats = _categories.where((c) => c != 'Все').toList();
        if (availableCats.isEmpty) {
          availableCats.add('Без категории');
        }
        final curIdx = availableCats.indexOf(_activeNote!.category);
        final delta =
            event.physicalKey == PhysicalKeyboardKey.arrowDown ? 1 : -1;
        final nextIdx = curIdx < 0
            ? 0
            : (curIdx + delta + availableCats.length) % availableCats.length;
        setState(() {
          _activeNote!.category = availableCats[nextIdx];
          _activeNote!.updatedAt = DateTime.now().millisecondsSinceEpoch;
        });
        _saveData();
        playSound('audio-volume-change');
        return true;
      }
    }
    

    if (alt && !_isQuickSearchOpen && _activeNote == null) {
      if (event.physicalKey == PhysicalKeyboardKey.arrowUp ||
          event.physicalKey == PhysicalKeyboardKey.arrowDown) {
        final allCats = <String>[
          'Все',
          ..._categories.where((c) => c != 'Все'),
        ];
        if (allCats.length > 1) {
          FocusManager.instance.primaryFocus?.unfocus();
          final curIdx = allCats.indexOf(_selectedCategory);
          final delta =
              event.physicalKey == PhysicalKeyboardKey.arrowDown ? 1 : -1;
          final nextIdx = curIdx < 0
              ? 0
              : (curIdx + delta + allCats.length) % allCats.length;
          setState(() {
            _selectedCategory = allCats[nextIdx];
            _gardenSelectedIndex = -1;
          });
          playSound('audio-volume-change');
        }
        return true;
      }
    }


    if (_activeNote == null && !_isQuickSearchOpen && !ctrl && !alt) {
      final isTyping =
          FocusManager.instance.primaryFocus?.context?.widget is EditableText;
      if (!isTyping &&
          !_mainSearchFocusNode.hasFocus &&
          event.physicalKey == PhysicalKeyboardKey.slash) {
        _mainSearchFocusNode.requestFocus();
        return true;
      }
      
      final notes = _visibleNotes;
      if (notes.isNotEmpty) {
        final isShift = HardwareKeyboard.instance.isShiftPressed;
        if (event.physicalKey == PhysicalKeyboardKey.tab) {
          FocusManager.instance.primaryFocus?.unfocus();
          setState(() {
            if (_gardenSelectedIndex < 0) {
              _gardenSelectedIndex = 0;
            } else {
              _gardenSelectedIndex =
                  (_gardenSelectedIndex + (isShift ? -1 : 1) + notes.length) %
                      notes.length;
            }
          });
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (_gardenSelectedIndex < 0 ||
                _gardenSelectedIndex >= notes.length) {
              return;
            }
            final cardCtx =
                _gardenCardKeys[notes[_gardenSelectedIndex].id]?.currentContext;
            if (cardCtx != null) {
              Scrollable.ensureVisible(
                cardCtx,
                alignment: 0.5,
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOutCubic,
              );
            }
          });
          return true;
        }

        if (_gardenSelectedIndex >= 0 &&
            _gardenSelectedIndex < notes.length &&
            (event.physicalKey == PhysicalKeyboardKey.enter ||
                event.physicalKey == PhysicalKeyboardKey.numpadEnter)) {
          _ignoreEnterUntil =
              DateTime.now().add(const Duration(milliseconds: 250));
          FocusManager.instance.primaryFocus?.unfocus();
          final target = notes[_gardenSelectedIndex];
          setState(() => _gardenSelectedIndex = -1);
          _openNote(target, edit: false);
          return true;
        }
      }
    }

    if (ctrl &&
        event.physicalKey == PhysicalKeyboardKey.delete &&
        !_isQuickSearchOpen &&
        !_isSketchBoardOpen) {
      if (_activeNote != null) {
        final target = _activeNote!;
        Future.microtask(() => _deleteNote(target));
        return true;
      }
      final notes = _visibleNotes;
      if (_gardenSelectedIndex >= 0 && _gardenSelectedIndex < notes.length) {
        final target = notes[_gardenSelectedIndex];
        setState(() => _gardenSelectedIndex = -1);
        Future.microtask(() => _deleteNote(target));
        return true;
      }
    }



    if (ctrl &&
        (event.physicalKey == PhysicalKeyboardKey.keyF ||
            event.physicalKey == PhysicalKeyboardKey.tab)) {
      if (!_isQuickSearchOpen) {
        Future.microtask(_showGlobalCommandSearch);
      }
      return true;
    }

    if (ctrl && event.physicalKey == PhysicalKeyboardKey.keyN) {
      if (!_isQuickSearchOpen &&
          !_isSketchBoardOpen &&
          !_isNewNoteDialogOpen) {
        if (_activeNote == null) {
          _createNewNote();
        } else {
          Future.microtask(_requestCreateNewNote);
        }
      }
      return true;
    }


    if (alt &&
        event.physicalKey == PhysicalKeyboardKey.keyN &&
        _activeNote != null &&
        !_isQuickSearchOpen &&
        !_isSketchBoardOpen) {
      if (_isEditing) {
        _saveActiveNote();
      } else {
        setState(() => _isEditing = true);
      }
      playSound('audio-volume-change');
      return true;
    }


    
    if (_isSketchBoardOpen && ctrl) {
      if (event.physicalKey == PhysicalKeyboardKey.keyZ) {
        _sketchUndoCallback?.call();
        return true;
      }
      if (event.physicalKey == PhysicalKeyboardKey.keyY) {
        _sketchRedoCallback?.call();
        return true;
      }
    }
    if (alt &&
        event.physicalKey == PhysicalKeyboardKey.keyK &&
        !_isQuickSearchOpen &&
        !_isSketchBoardOpen) {
      Future.microtask(_showAddCategoryDialog);
      return true;
    }


    
    if (_isSketchBoardOpen && !ctrl && !alt) {
      final isTyping =
          FocusManager.instance.primaryFocus?.context?.widget is EditableText;
      if (!isTyping) {
        final digitKeys = [
          PhysicalKeyboardKey.digit1,
          PhysicalKeyboardKey.digit2,
          PhysicalKeyboardKey.digit3,
          PhysicalKeyboardKey.digit4,
          PhysicalKeyboardKey.digit5,
          PhysicalKeyboardKey.digit6,
          PhysicalKeyboardKey.digit7,
          PhysicalKeyboardKey.digit8,
        ];
        final digitIdx = digitKeys.indexOf(event.physicalKey);
        if (digitIdx != -1) {
          _sketchSelectToolCallback?.call(digitIdx);
          return true;
        }
      }
    }
    

    if (alt &&
        event.physicalKey == PhysicalKeyboardKey.keyZ &&
        _activeNote != null &&
        !_isQuickSearchOpen &&
        !_isSketchBoardOpen) {
      setState(() => _isZenMode = !_isZenMode);
      playSound('audio-volume-change');
      return true;
    }

    if (alt &&
        event.physicalKey == PhysicalKeyboardKey.keyO &&
        _activeNote != null &&
        !_isEditing &&
        _isZenMode &&
        !_isQuickSearchOpen &&
        !_isSketchBoardOpen) {
      setState(() => _isReaderDrawerOpen = !_isReaderDrawerOpen);
      playSound('audio-volume-change');
      return true;
    }



    if (ctrl &&
        event.physicalKey == PhysicalKeyboardKey.tab &&
        !_isQuickSearchOpen &&
        !_isSketchBoardOpen) {
      final shift = HardwareKeyboard.instance.isShiftPressed;
      _cyclePinnedNotes(shift ? -1 : 1);
      return true;
    }

    if (ctrl &&
        event.physicalKey == PhysicalKeyboardKey.keyE &&
        _activeNote != null &&
        !_isQuickSearchOpen &&
        !_isSketchBoardOpen) {
      _togglePinNote(_activeNote!);
      return true;
    }



    if (ctrl &&
        event.physicalKey == PhysicalKeyboardKey.keyH &&
        !_isQuickSearchOpen &&
        !_isSketchBoardOpen &&
        !_isShortcutsHelpOpen) {
      _showShortcutsHelpModal();
      return true;
    }

    
    if (ctrl &&
        (event.physicalKey == PhysicalKeyboardKey.equal ||
            event.physicalKey == PhysicalKeyboardKey.numpadAdd)) {
      _changeFontScale(0.08);
      return true;
    }
    if (ctrl &&
        (event.physicalKey == PhysicalKeyboardKey.minus ||
            event.physicalKey == PhysicalKeyboardKey.numpadSubtract)) {
      _changeFontScale(-0.08);
      return true;
    }
    
    if (event.physicalKey == PhysicalKeyboardKey.escape) {
      if (_isQuickSearchOpen) {
        Navigator.of(context).maybePop();
        return true;
      }
      _handleEscapeKey();
      return true;
    }
    return false;
  }

  @override
  void initState() {
    super.initState();
    HardwareKeyboard.instance.addHandler(_onGlobalKeyEvent);
    _loadData();
  }

  @override
  void dispose() {
    HardwareKeyboard.instance.removeHandler(_onGlobalKeyEvent);
    _mainSearchFocusNode.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    try {
      final f = File(_storagePath);
      if (await f.exists()) {
        final raw = jsonDecode(await f.readAsString());
        if (raw is Map<String, dynamic>) {
          final list = raw['notes'];
          if (list is List) {
            setState(() {
              _notes = list
                  .whereType<Map<String, dynamic>>()
                  .map(LeafNote.fromJson)
                  .toList();
            });
          }
          if (raw['categories'] is List) {
            final loadedCats = List<String>.from(raw['categories'] as List);
            if (!loadedCats.contains('Все')) loadedCats.insert(0, 'Все');
            setState(() => _categories = loadedCats);
          }
          if (raw['atmosphereIndex'] is int) {
            setState(() => _atmosphereIndex = raw['atmosphereIndex'] as int);
          }
          if (raw['fontScale'] is num) {
            setState(() => _fontScale = (raw['fontScale'] as num).toDouble());
          }
          if (raw['enableWinF11TrayHotkey'] is bool) {
            final enabled = raw['enableWinF11TrayHotkey'] as bool;
            setState(() => _enableWinF11TrayHotkey = enabled);
            if (enabled) {
              try {
                await _windowChannel.invokeMethod(
                  'setGlobalTrayHotkey',
                  {'enabled': true},
                );
              } catch (_) {}
            }
          }
        }
      } else {
        setState(() {
          _notes = [
            LeafNote(
              id: 'welcome_leaf',
              title: 'Добро пожаловать в NanLeaf',
              category: 'Код и сниппеты',
              emoji: '🌿',
              body:
                  'Здесь удобно хранить большие заметки, конспекты и рабочие сниппеты кода.\n\nДобавляйте к словам символ решётки — например #flutter #linux #гайд — и они появятся в быстрой панели тегов сверху.\n\n```bash\nflutter build linux --release\n```\n\nНажмите «Редактировать», чтобы изменить этот лист, добавить заголовки или включить Zen-чтение.',
            ),
          ];
        });
        _saveData();
      }
    } catch (_) {}
  }


  Future<void> _saveData() async {
    try {
      final f = File(_storagePath);
      await f.writeAsString(jsonEncode({
        'notes': _notes.map((e) => e.toJson()).toList(),
        'categories': _categories,
        'atmosphereIndex': _atmosphereIndex,
        'fontScale': _fontScale,
        'enableWinF11TrayHotkey': _enableWinF11TrayHotkey,
      }));
    } catch (_) {}
  }



  void _showStatusSnack(String message, {Color? accent}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: _atm.surfaceHigh,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: BorderSide(
            color: (accent ?? _atm.leafTint).withOpacity(0.35),
          ),
        ),
        content: Text(
          message,
          style: TextStyle(color: _atm.textMain, fontSize: 14),
        ),
      ),
    );
  }
  


  

  Future<Directory> _writeBackupBundle(
      Directory targetBundleDir, DateTime now) async {
    if (!await targetBundleDir.exists()) {
      await targetBundleDir.create(recursive: true);
    }
    final bundleImagesDir = Directory('${targetBundleDir.path}/images');
    final imgRegex = RegExp(r'!\[([^\]]*)\]\(([^)\n]+)\)');
    final copiedMap = <String, String>{};

    final serializedNotes = <Map<String, dynamic>>[];
    for (final note in _notes) {
      final jsonMap = note.toJson();
      var body = (jsonMap['body'] ?? '').toString();

      for (final m in imgRegex.allMatches(body).toList()) {
        final fullMatch = m.group(0)!;
        final alt = m.group(1)!;
        final rawPath = m.group(2)!.trim();
        if (rawPath.startsWith('http://') || rawPath.startsWith('https://')) {
          continue;
        }
        final cleanPath = rawPath.startsWith('file://')
            ? Uri.parse(rawPath).toFilePath()
            : rawPath;
        final srcFile = File(cleanPath);
        if (await srcFile.exists()) {
          if (!await bundleImagesDir.exists()) {
            await bundleImagesDir.create(recursive: true);
          }
          final fileName = srcFile.uri.pathSegments.last;
          if (!copiedMap.containsKey(cleanPath)) {
            await srcFile.copy('${bundleImagesDir.path}/$fileName');
            copiedMap[cleanPath] = 'images/$fileName';
          }
          body = body.replaceAll(fullMatch, '![$alt](${copiedMap[cleanPath]})');
        }
      }

      jsonMap['body'] = body;
      serializedNotes.add(jsonMap);
    }

    final payload = const JsonEncoder.withIndent('  ').convert({
      'app': 'NanLeaf',
      'exportedAt': now.toIso8601String(),
      'categories': _categories,
      'notes': serializedNotes,
    });

    final jsonFile = File('${targetBundleDir.path}/backup.json');
    final tempFile = File('${jsonFile.path}.tmp');
    await tempFile.writeAsString(payload, flush: true);
    await tempFile.rename(jsonFile.path);

    return targetBundleDir;
  }

  Future<void> _exportBackup() async {
    try {
      final home = Platform.environment['HOME'] ?? '.';
      final dir = Directory('$home/Documents/NanLeaf_Backups');
      if (!await dir.exists()) {
        await dir.create(recursive: true);
      }
      final now = DateTime.now();
      String two(int n) => n.toString().padLeft(2, '0');
      final stamp =
          '${now.year}-${two(now.month)}-${two(now.day)}_${two(now.hour)}-${two(now.minute)}';
      final bundleDir = Directory('${dir.path}/nanleaf_backup_$stamp');

      await _writeBackupBundle(bundleDir, now);
      playSound('message-new-instant');
      _showStatusSnack('Бэкап с картинками сохранён: ${bundleDir.path}');
    } catch (e) {
      _showStatusSnack('Ошибка при создании бэкапа: $e');
    }
  }

  Future<void> _createAutoBackup({int maxBackups = 15}) async {
    try {
      if (_notes.isEmpty) return;

      final home = Platform.environment['HOME'] ?? '.';
      final dir = Directory('$home/Documents/NanLeaf_Backups');
      if (!await dir.exists()) {
        await dir.create(recursive: true);
      }

      final now = DateTime.now();
      String two(int n) => n.toString().padLeft(2, '0');
      final stamp =
          '${now.year}-${two(now.month)}-${two(now.day)}_${two(now.hour)}-${two(now.minute)}-${two(now.second)}';

      final bundleDir = Directory('${dir.path}/auto_backup_$stamp');
      await _writeBackupBundle(bundleDir, now);

      final autoDirs = dir
          .listSync()
          .whereType<Directory>()
          .where((d) => d.uri.pathSegments
              .where((s) => s.isNotEmpty)
              .last
              .startsWith('auto_backup_'))
          .toList()
        ..sort((a, b) => b.path.compareTo(a.path));

      if (autoDirs.length > maxBackups) {
        for (final oldDir in autoDirs.skip(maxBackups)) {
          await oldDir.delete(recursive: true);
        }
      }
    } catch (_) {}
  }




  Future<void> _showBackupDialog() async {
    final home = Platform.environment['HOME'] ?? '.';
    final backupDir = Directory('$home/Documents/NanLeaf_Backups');
    List<File> foundFiles = [];
    if (await backupDir.exists()) {
      for (final entity in backupDir.listSync()) {
        if (entity is Directory) {
          final innerJson = File('${entity.path}/backup.json');
          if (await innerJson.exists()) {
            foundFiles.add(innerJson);
          }
        } else if (entity is File && entity.path.endsWith('.json')) {
          foundFiles.add(entity);
        }
      }
      foundFiles.sort((a, b) => b.path.compareTo(a.path));
    }

    final customPathCtrl = TextEditingController();
    if (!mounted) return;

    await showDialog<void>(
      context: context,
      barrierColor: Colors.black54,
      builder: (ctx) => Dialog(
        backgroundColor: _atm.surfaceHigh,
        surfaceTintColor: Colors.transparent,
        elevation: 24,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: BorderSide(
            color: _atm.leafTint.withOpacity(0.45),
            width: 1.5,
          ),
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 500, maxHeight: 520),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Icon(Icons.sync_alt_rounded,
                        color: _atm.leafTint, size: 20),
                    const SizedBox(width: 10),
                    Text(
                      'Бэкап и восстановление (без дублей)',
                      style: TextStyle(
                        fontSize: 16.5,
                        fontWeight: FontWeight.w500,
                        color: _atm.textMain,
                      ),
                    ),

                    const Spacer(),
                    IconButton(
                      icon: Icon(Icons.close_rounded,
                          size: 20, color: _atm.textDim),
                      onPressed: () => Navigator.pop(ctx),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _atm.leafTint.withOpacity(0.16),
                          foregroundColor: _atm.leafTint,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 13),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                            side: BorderSide(
                                color: _atm.leafTint.withOpacity(0.35)),
                          ),
                        ),
                        onPressed: () async {
                          Navigator.pop(ctx);
                          await _exportBackup();
                        },
                        icon: const Icon(Icons.download_rounded, size: 19),
                        label: const Text('Создать резервную копию'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Tooltip(
                      message: 'Открыть папку с бэкапами',
                      child: OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: _atm.textMain,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 13),
                          side: BorderSide(
                              color: _atm.leafTint.withOpacity(0.35)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: () async {
                          if (!await backupDir.exists()) {
                            await backupDir.create(recursive: true);
                          }
                          if (Platform.isLinux) {
                            await Process.start('xdg-open', [backupDir.path],
                                mode: ProcessStartMode.detached);
                          } else if (Platform.isWindows) {
                            await Process.start('explorer', [backupDir.path],
                                mode: ProcessStartMode.detached);
                          } else if (Platform.isMacOS) {
                            await Process.start('open', [backupDir.path],
                                mode: ProcessStartMode.detached);
                          }
                        },
                        icon: Icon(Icons.folder_open_rounded,
                            size: 19, color: _atm.leafTint),
                        label: const Text('Папка'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  'Восстановить из резервной копии:',
                  style: TextStyle(fontSize: 13, color: _atm.textDim),
                ),
                const SizedBox(height: 8),
                if (foundFiles.isNotEmpty)
                  Flexible(
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: foundFiles.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 6),
                      itemBuilder: (_, idx) {
                        final f = foundFiles[idx];
                        final isFolderBundle = f.path.endsWith('/backup.json');
                        final name = isFolderBundle
                            ? f.parent.uri.pathSegments
                                .where((s) => s.isNotEmpty)
                                .last
                            : f.path.split('/').last;
                        return InkWell(
                          borderRadius: BorderRadius.circular(12),
                          onTap: () async {
                            Navigator.pop(ctx);
                            await _importBackupFromFile(f);
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 10),
                            decoration: BoxDecoration(
                              color: _atm.codeBg,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: _atm.hairline.withOpacity(0.10),
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                    isFolderBundle
                                        ? Icons.folder_zip_outlined
                                        : Icons.description_outlined,
                                    size: 17,
                                    color: _atm.leafTint),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    name,
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      color: _atm.textMain,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Icon(Icons.upload_rounded,
                                    size: 17, color: _atm.textDim),
                              ],
                            ),
                          ),

                        );
                      },
                    ),
                  )
                else
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      'В ~/Documents/NanLeaf_Backups пока нет копий.',
                      style: TextStyle(fontSize: 13, color: _atm.textDim),
                    ),
                  ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: customPathCtrl,
                        style: TextStyle(fontSize: 13.5),
                        decoration: InputDecoration(
                          hintText: 'Или вставьте путь к backup.json...',
                          hintStyle:
                              TextStyle(color: _atm.textDim, fontSize: 13),
                          filled: true,
                          fillColor: _atm.surfaceHigh,
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    IconButton(
                      tooltip: 'Импортировать по пути',
                      onPressed: () async {
                        final p = customPathCtrl.text.trim();
                        if (p.isEmpty) return;
                        Navigator.pop(ctx);
                        final target = Directory(p).existsSync()
                            ? File('$p/backup.json')
                            : File(p);
                        await _importBackupFromFile(target);
                      },
                      icon: Icon(Icons.file_upload_outlined,
                          color: _atm.leafTint),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }





  Future<void> _importBackupFromFile(File file) async {
    try {
      if (!await file.exists()) {
        _showStatusSnack('Файл не найден: ${file.path}');
        return;
      }
      final raw = jsonDecode(await file.readAsString());
      if (raw is! Map<String, dynamic> || raw['notes'] is! List) {
        _showStatusSnack('Неверный формат файла бэкапа');
        return;
      }

      final localImagesDir = await _ensureImagesDir();
      final backupImagesDir = Directory('${file.parent.path}/images');
      final restoredImagePaths = <String, String>{};
      if (await backupImagesDir.exists()) {
        for (final imgEntity in backupImagesDir.listSync().whereType<File>()) {
          final imgName = imgEntity.uri.pathSegments.last;
          final targetImgPath = '${localImagesDir.path}/$imgName';
          if (!await File(targetImgPath).exists()) {
            await imgEntity.copy(targetImgPath);
          }
          restoredImagePaths['images/$imgName'] = targetImgPath;
        }
      }

      final incomingNotes = (raw['notes'] as List)
          .whereType<Map<String, dynamic>>()
          .map((m) {
            final copy = Map<String, dynamic>.from(m);
            var body = (copy['body'] ?? '').toString();
            restoredImagePaths.forEach((relPath, absPath) {
              body = body.replaceAll('($relPath)', '($absPath)');
            });
            copy['body'] = body;
            return LeafNote.fromJson(copy);
          })
          .toList();

      int added = 0;
      int updated = 0;
      int skippedDuplicates = 0;

      final existingSignatures =
          _notes.map((n) => n.contentSignature).toSet();
      final byId = <String, int>{
        for (int i = 0; i < _notes.length; i++) _notes[i].id: i,
      };

      setState(() {
        if (raw['categories'] is List) {
          for (final cat in raw['categories'] as List) {
            final c = cat.toString().trim();
            if (c.isNotEmpty && !_categories.contains(c)) {
              _categories.add(c);
            }
          }
        }

        for (final inc in incomingNotes) {
          if (!_categories.contains(inc.category)) {
            _categories.add(inc.category);
          }
          final sig = inc.contentSignature;
          if (existingSignatures.contains(sig)) {
            skippedDuplicates++;
            continue;
          }
          if (byId.containsKey(inc.id)) {
            final idx = byId[inc.id]!;
            if (inc.updatedAt > _notes[idx].updatedAt) {
              _notes[idx] = inc;
              existingSignatures.add(sig);
              updated++;
            } else {
              skippedDuplicates++;
            }
          } else {
            _notes.insert(0, inc);
            existingSignatures.add(sig);
            byId[inc.id] = 0;
            added++;
          }
        }
      });

      await _saveData();
      playSound('message-new-instant');
      _showStatusSnack(
        'Импорт завершён — добавлено: $added, обновлено: $updated, дублей пропущено: $skippedDuplicates',
      );
    } catch (e) {
      _showStatusSnack('Ошибка импорта: $e');
    }
  }


  void _showGlobalCommandSearch() {
    if (_isQuickSearchOpen) return;
    if (_isEditing && _activeNote != null) {
      _syncChunksToBody();
      _saveActiveNote();
    }
    _isQuickSearchOpen = true;
    String query = '';
    String catFilter = _selectedCategory;
    int selectedIndex = 0;
    final catScroll = ScrollController();

    final hexTint =
        '#${_atm.leafTint.value.toRadixString(16).substring(2).padLeft(6, '0')}';

    final botanicalEngravingSvg = '''
<svg xmlns="http://w3.org" viewBox="0 0 320 320" width="320" height="320">
  <circle cx="170" cy="160" r="138" fill="none" stroke="$hexTint" stroke-opacity="0.10" stroke-width="1" stroke-dasharray="2 8"/>
  <circle cx="170" cy="160" r="98" fill="none" stroke="$hexTint" stroke-opacity="0.14" stroke-width="1"/>
  <path d="M95 275 C125 210, 155 135, 225 45" fill="none" stroke="$hexTint" stroke-opacity="0.34" stroke-width="2" stroke-linecap="round"/>
  <path d="M185 95 C225 75, 265 85, 275 115 C245 135, 205 125, 185 95 Z" fill="$hexTint" fill-opacity="0.08" stroke="$hexTint" stroke-opacity="0.35" stroke-width="1.5"/>
  <path d="M155 142 C115 115, 85 125, 78 155 C108 175, 138 165, 155 142 Z" fill="$hexTint" fill-opacity="0.08" stroke="$hexTint" stroke-opacity="0.35" stroke-width="1.5"/>
  <path d="M142 185 C185 170, 222 185, 228 218 C195 232, 160 218, 142 185 Z" fill="$hexTint" fill-opacity="0.08" stroke="$hexTint" stroke-opacity="0.35" stroke-width="1.5"/>
  <path d="M118 228 C82 212, 55 225, 52 252 C80 265, 106 254, 118 228 Z" fill="$hexTint" fill-opacity="0.07" stroke="$hexTint" stroke-opacity="0.3" stroke-width="1.4"/>
</svg>
''';

    showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Поиск по саду',
      barrierColor: Colors.black.withOpacity(0.65),
      transitionDuration: const Duration(milliseconds: 140),
      pageBuilder: (ctx, _, __) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            final rawQ = query.trim();
            final globalMatch = RegExp(
              r'^global(?:\s+(.*))?$',
              caseSensitive: false,
            ).firstMatch(rawQ);
            final isGlobalOverride = globalMatch != null;
            final effectiveCat = isGlobalOverride ? 'Все' : catFilter;
            final q = (isGlobalOverride
                    ? (globalMatch.group(1) ?? '')
                    : rawQ)
                .trim()
                .toLowerCase();
            final allCats = ['Все', ..._categories];

            final results = _notes.where((n) {
              if (effectiveCat != 'Все' && n.category != effectiveCat) {
                return false;
              }
              if (q.isEmpty) return true;
              return n.title.toLowerCase().contains(q) ||
                  n.plainPreview.toLowerCase().contains(q) ||
                  n.category.toLowerCase().contains(q) ||
                  n.tags.any((t) => t.toLowerCase().contains(q));
            }).toList();

            if (results.isEmpty) {
              selectedIndex = 0;
            } else if (selectedIndex >= results.length) {
              selectedIndex = results.length - 1;
            }

            _searchMoveSelectionCallback = (delta) {
              if (results.isEmpty) return;
              setModalState(() {
                selectedIndex =
                    (selectedIndex + delta + results.length) % results.length;
              });
            };
            _searchConfirmSelectionCallback = () {
              if (results.isEmpty) return;
              final target = results[selectedIndex];
              Navigator.of(ctx).pop();
              _openNote(target, edit: false);
            };

            return Material(
              color: _atm.bg.withOpacity(0.95),
              child: SafeArea(
                child: Stack(
                  children: [
                    Positioned(
                      right: 24,
                      bottom: 16,
                      child: IgnorePointer(
                        child: SvgPicture.string(
                          botanicalEngravingSvg,
                          width: 340,
                          height: 340,
                        ),
                      ),
                    ),
                    Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 960),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(44, 48, 44, 36),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    'NANLEAF  ·  ГЛОБАЛЬНЫЙ ПОИСК',
                                    style: TextStyle(
                                      fontSize: 11,
                                      letterSpacing: 2.2,
                                      fontWeight: FontWeight.w700,
                                      color: _atm.leafTint.withOpacity(0.9),
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    '↑↓ / TAB — выбор   ·   ENTER — открыть   ·   ESC — выход',
                                    style: TextStyle(
                                      fontSize: 11.5,
                                      color: _atm.textDim.withOpacity(0.65),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  IconButton(
                                    tooltip: 'Закрыть',
                                    constraints: const BoxConstraints(),
                                    padding: const EdgeInsets.all(4),
                                    icon: Icon(Icons.close_rounded,
                                        size: 22, color: _atm.textDim),
                                    onPressed: () => Navigator.of(ctx).pop(),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 22),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Expanded(
                                    child: TextField(
                                      autofocus: true,
                                      onChanged: (val) => setModalState(() {
                                        query = val;
                                        selectedIndex = 0;
                                      }),
                                      onSubmitted: (_) {
                                        if (results.isNotEmpty) {
                                          final target =
                                              results[selectedIndex];
                                          Navigator.of(ctx).pop();
                                          _openNote(target, edit: false);
                                        }
                                      },
                                      style: TextStyle(
                                        fontSize: 32,
                                        fontWeight: FontWeight.w300,
                                        letterSpacing: -0.5,
                                        color: _atm.textMain,
                                      ),
                                      decoration: InputDecoration(
                                        hintText:
                                            'Запрос (или global ... по всем)...',
                                        hintStyle: TextStyle(
                                          fontSize: 30,
                                          fontWeight: FontWeight.w300,
                                          color:
                                              _atm.textDim.withOpacity(0.38),
                                        ),
                                        border: InputBorder.none,
                                        isDense: true,
                                        contentPadding: EdgeInsets.zero,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 6),
                                    child: Text(
                                      '${results.length} ${_pluralLeaves(results.length)}',
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: _atm.leafTint,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                                const SizedBox(height: 14),
                                Container(
                                  height: 1.4,
                                  color: _atm.leafTint.withOpacity(0.32),
                                ),
                                const SizedBox(height: 16),
                                _buildSeamlessSearchBody(
                                  ctx: ctx,
                                  catScroll: catScroll,
                                  allCats: allCats,
                                  catFilter: catFilter,
                                  results: results,
                                  selectedIndex: selectedIndex,
                                  onHoverRow: (idx) => setModalState(
                                      () => selectedIndex = idx),
                                  onSelectCat: (cat) {
                                    setModalState(() {
                                      catFilter = cat;
                                      selectedIndex = 0;
                                    });
                                    setState(() {
                                      _selectedCategory = cat;
                                      _activeNote = null;
                                    });
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
          },
        );
      },
    ).whenComplete(() {
      _searchMoveSelectionCallback = null;
      _searchConfirmSelectionCallback = null;
      catScroll.dispose();
      _isQuickSearchOpen = false;
    });
  }




  String _pluralLeaves(int count) {
    final mod100 = count % 100;
    if (mod100 >= 11 && mod100 <= 14) return 'листьев';
    switch (count % 10) {
      case 1:
        return 'лист';
      case 2:
      case 3:
      case 4:
        return 'листа';
      default:
        return 'листьев';
    }
  }

  Widget _buildSeamlessSearchBody({
    required BuildContext ctx,
    required ScrollController catScroll,
    required List<String> allCats,
    required String catFilter,
    required List<LeafNote> results,
    required int selectedIndex,
    required ValueChanged<int> onHoverRow,
    required ValueChanged<String> onSelectCat,
  }) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            height: 36,
            child: Listener(
              onPointerSignal: (event) {
                if (event is PointerScrollEvent && catScroll.hasClients) {
                  final next = (catScroll.offset +
                          event.scrollDelta.dy +
                          event.scrollDelta.dx)
                      .clamp(0.0, catScroll.position.maxScrollExtent);
                  catScroll.jumpTo(next);
                }
              },
              child: ListView.separated(
                controller: catScroll,
                scrollDirection: Axis.horizontal,
                itemCount: allCats.length,
                separatorBuilder: (_, __) => const SizedBox(width: 22),
                itemBuilder: (_, idx) {
                  final cat = allCats[idx];
                  final selected = catFilter == cat;
                  final count = cat == 'Все'
                      ? _notes.length
                      : _notes.where((n) => n.category == cat).length;
                  final accent = cat == 'Все'
                      ? _atm.leafTint
                      : LeafTheme.colorForCategory(cat, _categories);

                  return MouseRegion(
                    cursor: SystemMouseCursors.click,
                    child: GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => onSelectCat(cat),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                decoration: BoxDecoration(
                                  color: selected
                                      ? accent
                                      : accent.withOpacity(0.45),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 7),
                              Text(
                                cat,
                                style: TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: selected
                                      ? FontWeight.w700
                                      : FontWeight.w400,
                                  color: selected
                                      ? _atm.textMain
                                      : _atm.textDim.withOpacity(0.75),
                                ),
                              ),
                              const SizedBox(width: 5),
                              Text(
                                '$count',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: selected
                                      ? accent
                                      : _atm.textDim.withOpacity(0.45),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 5),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 160),
                            height: 2,
                            width: selected ? 28 : 0,
                            decoration: BoxDecoration(
                              color: accent,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: results.isEmpty
                ? Center(
                    child: Text(
                      'В разделе «$catFilter» ничего не найдено',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w300,
                        color: _atm.textDim,
                      ),
                    ),
                  )
                : ListView.separated(
                    itemCount: results.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 6),
                    itemBuilder: (_, idx) {
                      final note = results[idx];
                      final isRowActive = idx == selectedIndex;
                      final accent = LeafTheme.colorForCategory(
                          note.category, _categories);
                      final preview = note.plainPreview.trim();

                      return MouseRegion(
                        cursor: SystemMouseCursors.click,
                        onEnter: (_) => onHoverRow(idx),
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                            Navigator.of(ctx).pop();
                            _openNote(note, edit: false);
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 110),
                            padding: const EdgeInsets.symmetric(
                                vertical: 12, horizontal: 14),
                            decoration: BoxDecoration(
                              color: isRowActive
                                  ? accent.withOpacity(0.18)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(13),
                              border: Border.all(
                                color: isRowActive
                                    ? accent.withOpacity(0.55)
                                    : _atm.textDim.withOpacity(0.10),
                                width: isRowActive ? 1.2 : 0.8,
                              ),
                            ),
                            child: Row(
                              children: [
                                AnimatedContainer(
                                  duration: const Duration(milliseconds: 110),
                                  width: 4,
                                  height: isRowActive ? 26 : 0,
                                  margin: EdgeInsets.only(
                                      right: isRowActive ? 12 : 0),
                                  decoration: BoxDecoration(
                                    color: accent,
                                    borderRadius: BorderRadius.circular(2),
                                  ),
                                ),
                                _buildNoteIconWidget(
                                  note.emoji,
                                  size: 20,
                                  color: accent,
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        note.title.isEmpty
                                            ? 'Без названия'
                                            : note.title,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 16.5,
                                          fontWeight: FontWeight.w600,
                                          letterSpacing: -0.15,
                                          color: isRowActive
                                              ? _atm.textMain
                                              : _atm.textMain.withOpacity(0.88),
                                        ),
                                      ),
                                      if (preview.isNotEmpty) ...[
                                        const SizedBox(height: 3),
                                        Text(
                                          preview,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            fontSize: 13.5,
                                            color:
                                                _atm.textDim.withOpacity(0.82),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),

                              const SizedBox(width: 16),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    width: 7,
                                    height: 7,
                                    decoration: BoxDecoration(
                                      color: accent,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                  const SizedBox(width: 7),
                                  Text(
                                    note.category,
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w500,
                                      color: accent.withOpacity(0.9),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Icon(
                                    Icons.north_east_rounded,
                                    size: 16,
                                    color: _atm.textDim.withOpacity(0.45),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
          ),
        ],
      ),
    );
  }
                                    





  Widget _buildNavigatorSidebar({
    required List<String> allCats,
    required String catFilter,
    required ValueChanged<String> onSelectCat,
  }) {
    return Container(
      width: 225,
      padding: const EdgeInsets.fromLTRB(14, 20, 14, 16),
      decoration: BoxDecoration(
        color: _atm.bg.withOpacity(0.55),
        border: Border(
          right: BorderSide(
            color: _atm.leafTint.withOpacity(0.14),
            width: 1,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                Icon(Icons.explore_outlined, size: 18, color: _atm.leafTint),
                const SizedBox(width: 8),
                Text(
                  'НАВИГАТОР',
                  style: TextStyle(
                    fontSize: 11.5,
                    letterSpacing: 1.1,
                    fontWeight: FontWeight.w700,
                    color: _atm.leafTint,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Expanded(
            child: ListView.separated(
              itemCount: allCats.length,
              separatorBuilder: (_, __) => const SizedBox(height: 4),
              itemBuilder: (_, idx) {
                final cat = allCats[idx];
                final selected = catFilter == cat;
                final count = cat == 'Все'
                    ? _notes.length
                    : _notes.where((n) => n.category == cat).length;
                final catAccent = cat == 'Все'
                    ? _atm.leafTint
                    : LeafTheme.colorForCategory(cat, _categories);

                return InkWell(
                  borderRadius: BorderRadius.circular(11),
                  onTap: () => onSelectCat(cat),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(
                      color: selected
                          ? catAccent.withOpacity(0.18)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(11),
                      border: Border.all(
                        color: selected
                            ? catAccent.withOpacity(0.45)
                            : Colors.transparent,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: catAccent,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            cat,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight:
                                  selected ? FontWeight.w600 : FontWeight.w400,
                              color: selected ? _atm.textMain : _atm.textDim,
                            ),
                          ),
                        ),
                        Text(
                          '$count',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: selected
                                ? catAccent
                                : _atm.textDim.withOpacity(0.65),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlobalSearchResults(
    BuildContext ctx,
    List<LeafNote> results,
    String catFilter,
  ) {
    if (results.isEmpty) {
      return Center(
        child: Text(
          'В разделе «$catFilter» листья не найдены',
          style: TextStyle(fontSize: 15, color: _atm.textDim),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = 14.0;
        final cols = (constraints.maxWidth / 245).floor().clamp(1, 3);
        final cardWidth = (constraints.maxWidth - gap * (cols - 1)) / cols;

        return SingleChildScrollView(
          child: Wrap(
            spacing: gap,
            runSpacing: gap,
            children: results.map((note) {
              final accent =
                  LeafTheme.colorForCategory(note.category, _categories);
              return MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    Navigator.of(ctx).pop();
                    _openNote(note, edit: false);
                  },
                  child: Container(
                    width: cardWidth,
                    height: 152,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: _atm.bg.withOpacity(0.62),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(20),
                        bottomRight: Radius.circular(20),
                        topRight: Radius.circular(7),
                        bottomLeft: Radius.circular(7),
                      ),
                      border: Border.all(
                        color: accent.withOpacity(0.28),
                        width: 1.0,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            _buildNoteIconWidget(
                              note.emoji,
                              size: 16,
                              color: accent,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                note.category,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                  color: accent,
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),
                        Text(
                          note.title.isEmpty ? 'Без названия' : note.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 14.5,
                            height: 1.25,
                            fontWeight: FontWeight.w600,
                            color: _atm.textMain.withOpacity(0.92),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Expanded(
                          child: Text(
                            note.plainPreview.trim(),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12.5,
                              height: 1.38,
                              color: _atm.textDim,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }








    Future<void> _showQuickSearchModal() async {
    _isQuickSearchOpen = true;
    final modalCtrl = TextEditingController(text: _searchQuery);
    String localQuery = _searchQuery;

    try {
      await showDialog<void>(
        context: context,
        builder: (ctx) => StatefulBuilder(
          builder: (ctx, setModalState) {
            final q = localQuery.trim().toLowerCase();
            final matches = q.isEmpty
                ? _notes.take(8).toList()
                : _notes.where((note) {
                    if (q.startsWith('#')) {
                      return note.tags.any((t) => t.contains(q)) ||
                          note.body.toLowerCase().contains(q) ||
                          note.title.toLowerCase().contains(q);
                    }
                    return note.title.toLowerCase().contains(q) ||
                        note.body.toLowerCase().contains(q) ||
                        note.category.toLowerCase().contains(q);
                  }).toList();

          return Dialog(
            backgroundColor: _atm.surface,
            alignment: Alignment.topCenter,
            insetPadding: const EdgeInsets.fromLTRB(24, 56, 24, 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: BorderSide(color: _atm.leafTint.withOpacity(0.32)),
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 780, maxHeight: 540),
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.search_rounded,
                            size: 24, color: _atm.leafTint),
                        const SizedBox(width: 14),
                        Expanded(
                          child: TextField(
                            controller: modalCtrl,
                            autofocus: true,
                            style: TextStyle(
                              fontSize: 18,
                              color: _atm.textMain,
                            ),
                            decoration: InputDecoration(
                              hintText:
                                  'Быстрый переход: заголовок, текст, код или #тег...',
                              hintStyle: TextStyle(
                                fontSize: 16,
                                color: _atm.textDim.withOpacity(0.85),
                              ),
                              border: InputBorder.none,
                              isDense: true,
                            ),
                            onChanged: (val) =>
                                setModalState(() => localQuery = val),
                            onSubmitted: (_) {
                              if (matches.isNotEmpty) {
                                Navigator.pop(ctx);
                                _openNote(matches.first, edit: false);
                              }
                            },
                          ),
                        ),
                        if (localQuery.isNotEmpty)
                          IconButton(
                            constraints: const BoxConstraints(),
                            padding: const EdgeInsets.all(4),
                            icon: Icon(Icons.close_rounded,
                                size: 20, color: _atm.textDim),
                            onPressed: () {
                              modalCtrl.clear();
                              setModalState(() => localQuery = '');
                            },
                          ),
                      ],
                    ),

                    Divider(
                        height: 20, color: _atm.hairline.withOpacity(0.06)),
                    if (matches.isEmpty)
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 28),
                        child: Center(
                          child: Text(
                            'Ничего не найдено',
                            style: TextStyle(
                                color: _atm.textDim, fontSize: 14.5),
                          ),
                        ),
                      )
                    else
                      Flexible(
                        child: ListView.separated(
                          shrinkWrap: true,
                          itemCount: matches.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 6),
                          itemBuilder: (_, idx) {
                            final item = matches[idx];
                            final catColor = LeafTheme.colorForCategory(
                                item.category, _categories);
                            return InkWell(
                              borderRadius: BorderRadius.circular(14),
                              onTap: () {
                                Navigator.pop(ctx);
                                _openNote(item, edit: false);
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 10),
                                decoration: BoxDecoration(
                                  color: _atm.surfaceHigh,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Row(
                                  children: [
                                    Text(item.emoji,
                                        style: TextStyle(fontSize: 18)),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.title.isEmpty
                                                ? 'Без названия'
                                                : item.title,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w600,
                                              color: _atm.textMain,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            item.plainPreview,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              fontSize: 12.5,
                                              color: _atm.textDim,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                                                   const SizedBox(width: 10),
                                    Text(
                                      item.category,
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: catColor.withOpacity(0.9),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      );
    } finally {
      _isQuickSearchOpen = false;
    }
  }



  void _handleEscapeKey() {
    if (_isShortcutsHelpOpen) {
      Navigator.of(context).pop();
      return;
    }

    if (_activeNote != null) {
      if (_isZenMode) {
        setState(() => _isZenMode = false);
        playSound('audio-volume-change');
        return;
      }
      if (_isEditing) {
        _saveActiveNote();
      }
      setState(() {
        _activeNote = null;
        _tagShuffleSeed = DateTime.now().millisecondsSinceEpoch;
        _isEditing = false;
      });
      playSound('audio-volume-change');
      return;
    }

    if (_searchQuery.isNotEmpty || _selectedTag != null) {
      _searchCtrl.clear();
      setState(() {
        _searchQuery = '';
        _selectedTag = null;
      });
      playSound('audio-volume-change');
    }
  }


  Future<void> _requestCreateNewNote() async {
    if (_isNewNoteDialogOpen) return;
    if (_activeNote == null) {
      _createNewNote();
      return;
    }

    _isNewNoteDialogOpen = true;
    try {
      final solidBg = Color.alphaBlend(
        _atm.surfaceHigh,
        _atm.bg.withAlpha(255),
      );
      final accent =
          LeafTheme.colorForCategory(_activeNote!.category, _categories);
      final hexAccent =
          '#${accent.value.toRadixString(16).substring(2).padLeft(6, '0')}';

      final newLeafSvg = '''
<svg xmlns="http://w3.org" viewBox="0 0 380 86" width="380" height="86">
  <defs>
    <linearGradient id="nlGrad" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0%" stop-color="$hexAccent" stop-opacity="0.24"/>
      <stop offset="100%" stop-color="$hexAccent" stop-opacity="0.05"/>
    </linearGradient>
  </defs>
  <rect width="380" height="86" rx="16" fill="url(#nlGrad)"/>
  <circle cx="48" cy="43" r="24" fill="$hexAccent" fill-opacity="0.16"/>
  <path d="M48 25 C61 33, 64 47, 48 61 C32 47, 35 33, 48 25 Z" fill="none" stroke="$hexAccent" stroke-width="2.1"/>
  <line x1="48" y1="33" x2="48" y2="61" stroke="$hexAccent" stroke-width="1.8" stroke-linecap="round"/>
  <circle cx="62" cy="54" r="9.5" fill="$hexAccent"/>
  <line x1="62" y1="50" x2="62" y2="58" stroke="#ffffff" stroke-width="2" stroke-linecap="round"/>
  <line x1="58" y1="54" x2="66" y2="54" stroke="#ffffff" stroke-width="2" stroke-linecap="round"/>
</svg>
''';

      final confirmed = await showDialog<bool>(
        context: context,
        barrierColor: Colors.black54,
        builder: (ctx) => Dialog(
          backgroundColor: solidBg,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: BorderSide(color: accent.withOpacity(0.35), width: 1.3),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: SvgPicture.string(
                          newLeafSvg,
                          width: double.infinity,
                          height: 82,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 88, right: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Создать новый лист?',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: _atm.textMain,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              _isEditing
                                  ? 'Текущий лист автоматически сохранится'
                                  : 'Переход из режима просмотра',
                              style: TextStyle(
                                fontSize: 12.5,
                                color: _atm.textDim,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    _isEditing
                        ? 'Все внесённые изменения в текущем листе будут бережно сохранены, после чего откроется новый чистый лист.'
                        : 'Текущий открытый лист закроется, и вы сразу перейдёте к созданию нового чистого листа.',
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.45,
                      color: _atm.textMain.withOpacity(0.88),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () => Navigator.pop(ctx, false),
                        child: Text(
                          'Отмена (Esc)',
                          style: TextStyle(
                            fontSize: 14,
                            color: _atm.textDim,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      FilledButton.icon(
                        autofocus: true,
                        style: FilledButton.styleFrom(
                          backgroundColor: accent,
                          foregroundColor: _atm.bg,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 11),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: () => Navigator.pop(ctx, true),
                        icon: const Icon(Icons.add_rounded, size: 18),
                        label: const Text(
                          'ОК',
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      if (confirmed == true) {
        _createNewNote();
      }
    } finally {
      _isNewNoteDialogOpen = false;
    }
  }




  void _createNewNote() {
    if (_isEditing && _activeNote != null) _saveActiveNote();
    final customCats = _categories.where((c) => c != 'Все').toList();
    final targetCat = _selectedCategory == 'Все'
        ? (customCats.isNotEmpty ? customCats.first : 'Без категории')
        : _selectedCategory;
    const initialBody = '';

    final note = LeafNote(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: '',
      body: initialBody,
      category: targetCat,
      emoji: '🍃',
    );
    setState(() {
      _notes.insert(0, note);
      _activeNote = note;
      _titleCtrl.text = '';
      _bodyCtrl.text = initialBody;
      _isEditing = true;
    });
    playSound('dialog-information');
    _saveData();
  }

  void _openNote(LeafNote note, {bool edit = false}) {
    setState(() {
      _gardenSelectedIndex = -1;
      _activeNote = note;
      _titleCtrl.text = note.title;
      _bodyCtrl.text = note.body;
      _isEditing = edit;
    });
    playSound('audio-volume-change');
  }


  void _openNoteByTitleFragment(String fragment) {
    final needle = fragment.trim().toLowerCase();
    if (needle.isEmpty) return;

    LeafNote? target;
    for (final n in _notes) {
      if (n.id == _activeNote?.id) continue;
      if (n.title.toLowerCase().contains(needle)) {
        target = n;
        break;
      }
    }
    if (target == null) return;

    final prev = _activeNote;
    if (prev != null) {
      if (_isEditing) _saveActiveNote();
      prev.isPinned = true;
      _saveData();
    }

    _openNote(target, edit: false);
  }

  void _navigateAdjacentNote(int offset) {
    final current = _activeNote;
    if (current == null) return;
    final list = _visibleNotes;
    if (list.length < 2) return;

    final idx = list.indexWhere((n) => n.id == current.id);
    if (idx == -1) return;

    if (_isEditing) {
      _saveActiveNote();
    }

    final nextIdx = (idx + offset + list.length) % list.length;
    _openNote(list[nextIdx], edit: false);
  }

  void _cyclePinnedNotes(int offset) {
    final pinned = _pinnedNotes;
    if (pinned.isEmpty) return;

    if (_isEditing) {
      _saveActiveNote();
    }

    final current = _activeNote;
    if (current == null) {
      _openNote(pinned.first, edit: false);
      return;
    }

    final idx = pinned.indexWhere((n) => n.id == current.id);
    if (idx == -1) {
      _openNote(pinned.first, edit: false);
      return;
    }

    final nextIdx = (idx + offset + pinned.length) % pinned.length;
    _openNote(pinned[nextIdx], edit: false);
  }


  void _saveActiveNote() {
    final note = _activeNote;
    if (note == null) return;
    setState(() {
      final rawTitle = _titleCtrl.text.trim();
      note.title = rawTitle.isEmpty ? 'Без названия' : rawTitle;
      note.body = _bodyCtrl.text;
      note.updatedAt = DateTime.now().millisecondsSinceEpoch;
      _isEditing = false;
      _isAltToolbarHintVisible = false;
    });
    playSound('audio-volume-change');
    _saveData();
    Future.microtask(() => _createAutoBackup(maxBackups: 15));
  }

  Future<void> _deleteNote(LeafNote note) async {
    const dangerColor = Color(0xFFD66A5E);
    final titleText = note.title.trim().isEmpty ? 'Без названия' : note.title.trim();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: _atm.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(26),
          side: BorderSide(color: dangerColor.withOpacity(0.32)),
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: 84,
                  height: 84,
                  child: CustomPaint(
                    painter: FallingLeafArtPainter(accent: dangerColor),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Точно удалить заметку?',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: _atm.textMain,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '«$titleText» будет удалена без возможности восстановления.',
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.4,
                    color: _atm.textDim,
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: _atm.textMain,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          side: BorderSide(
                              color: _atm.hairline.withOpacity(0.14)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        onPressed: () => Navigator.pop(ctx, false),
                        child: const Text('Отмена'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: dangerColor.withOpacity(0.18),
                          foregroundColor: dangerColor,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                            side: BorderSide(
                                color: dangerColor.withOpacity(0.45)),
                          ),
                        ),
                        onPressed: () => Navigator.pop(ctx, true),
                        child: const Text(
                          'Удалить',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (confirmed != true) return;

    setState(() {
      _notes.remove(note);
      if (_activeNote?.id == note.id) {
        _activeNote = null;
        _tagShuffleSeed = DateTime.now().millisecondsSinceEpoch;
        _isEditing = false;
        _isZenMode = false;
      }
    });
    playSound('audio-volume-change');
    _saveData();
  }

  void _insertMediaBlock(String block) {
    if (_chunkCtrls.isEmpty) {
      final text = _bodyCtrl.text;
      final sel = _bodyCtrl.selection;
      final start = sel.isValid && sel.start >= 0 ? sel.start : text.length;
      final end = sel.isValid && sel.end >= 0 ? sel.end : text.length;
      final newText = text.replaceRange(start, end, block);
      setState(() {
        _bodyCtrl.value = TextEditingValue(
          text: newText,
          selection: TextSelection.collapsed(offset: start + block.length),
        );
      });
      return;
    }

    final idx = _activeChunkIdx.clamp(0, _chunkCtrls.length - 1);
    final ctrl = _chunkCtrls[idx];
    final text = ctrl.text;
    final sel = ctrl.selection;
    final start = sel.isValid && sel.start >= 0 ? sel.start : text.length;
    final end = sel.isValid && sel.end >= 0 ? sel.end : text.length;

    ctrl.text = text.replaceRange(start, end, block);
    _syncChunksToBody();
    _activeChunkIdx = idx + 1;
    setState(() {});
  }




  void _insertSmartSnippet(String snippet, {int cursorBackOffset = 0}) {
    if (_chunkCtrls.isEmpty) {
      final text = _bodyCtrl.text;
      final sel = _bodyCtrl.selection;
      final start = sel.isValid && sel.start >= 0 ? sel.start : text.length;
      final end = sel.isValid && sel.end >= 0 ? sel.end : text.length;
      final newText = text.replaceRange(start, end, snippet);
      setState(() {
        _bodyCtrl.value = TextEditingValue(
          text: newText,
          selection: TextSelection.collapsed(
            offset: start + snippet.length - cursorBackOffset,
          ),
        );
      });
      return;
    }


  void _insertMediaBlock(String block) {
    if (_chunkCtrls.isEmpty) {
      final text = _bodyCtrl.text;
      final sel = _bodyCtrl.selection;
      final start = sel.isValid && sel.start >= 0 ? sel.start : text.length;
      final end = sel.isValid && sel.end >= 0 ? sel.end : text.length;
      final newText = text.replaceRange(start, end, block);
      setState(() {
        _bodyCtrl.value = TextEditingValue(
          text: newText,
          selection: TextSelection.collapsed(offset: start + block.length),
        );
      });
      return;
    }

    final idx = _activeChunkIdx.clamp(0, _chunkCtrls.length - 1);
    final ctrl = _chunkCtrls[idx];
    final text = ctrl.text;
    final sel = ctrl.selection;
    final start = sel.isValid && sel.start >= 0 ? sel.start : text.length;
    final end = sel.isValid && sel.end >= 0 ? sel.end : text.length;

    ctrl.text = text.replaceRange(start, end, block);
    _syncChunksToBody();
    _activeChunkIdx = idx + 1;
    setState(() {});
  }



    final idx = _activeChunkIdx.clamp(0, _chunkCtrls.length - 1);
    final ctrl = _chunkCtrls[idx];
    final text = ctrl.text;
    final sel = ctrl.selection;
    final start = sel.isValid && sel.start >= 0 ? sel.start : text.length;
    final end = sel.isValid && sel.end >= 0 ? sel.end : text.length;
    final newText = text.replaceRange(start, end, snippet);

    ctrl.value = TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(
        offset: start + snippet.length - cursorBackOffset,
      ),
    );
    _syncChunksToBody();
    setState(() {});
  }

  void _insertCodeTemplate() {
    _insertSmartSnippet('\n```dart\n// ваш код здесь\n```\n',
        cursorBackOffset: 5);
  }

  void _insertTableBlock() {
    _insertMediaBlock(
      '\n:::table\nКолонка 1 | Колонка 2 | Статус\nТекст | Описание | [ok] Готово\n:::\n',
    );
    setState(() {});
  }



  void _showLeafEmojiPicker(LeafNote note, Color accent) {
    const quickEmojis = [
      // 1. Природа и атмосфера
      '🍃', '🌿', '🌱', '🍀', '🌲', '🌳', '🌴', '🌵',
      '🌸', '🌺', '🌻', '🌷', '🍁', '🍂', '🌾', '🪴',
      '❄️', '🌊', '💧', '🔥', '⚡', '☀️', '🌙', '⭐',
      '✨', '🌟', '🌈', '☁️', '⛰️', '🌋', '🪐', '🌍',

      // 2. Код, IT, разработка, железо и сети
      '🧑‍💻', '💻', '🖥️', '⌨️', '🖱️', '📟', '🧮', '💾',
      '💿', '📱', '🔌', '🔋', '📡', '🛰️', '🌐', '🔗',
      '🔀', '🔁', '🐛', '🏗️', '🧱', '⚙️', '🛠️', '🔧',
      '🔨', '🪛', '🔩', '🧲', '🧪', '🔬', '🧬', '🤖',
      '👾', '🕹️', '🛡️', '🔒', '🔓', '🔑', '🗝️', '📶',

      // 3. Офис, документы, аналитика и задачи
      '📌', '📍', '📎', '🖇️', '📁', '📂', '🗂️', '📋',
      '📄', '📃', '📑', '📊', '📈', '📉', '📅', '📆',
      '⏰', '⏳', '⌛', '🔍', '🔎', '💡', '🧠', '🎯',
      '✅', '☑️', '❌', '⚠️', '❗', '❓', '💬', '💭',

      // 4. Учёба, фокус и акценты
      '📚', '📖', '📓', '📔', '✏️', '🖊️', '🖋️', '📐',
      '📏', '📦', '🏷️', '🔖', '🚀', '💎', '☕', '🍵',
      '🦊', '🦉', '🐝', '🦋', '🐢', '🐋', '🩷', '🧡',

      // 5. Бизнес, медиа, дизайн и порядок
      '💰', '💳', '🧾', '🏦', '🏢', '🚚', '🗺️', '🧭',
      '📢', '🔔', '🎨', '📷', '🎧', '🎬', '🧩', '♻️'
    ];
    final solidBg = Color.alphaBlend(
      _atm.surfaceHigh,
      _atm.bg.withAlpha(255),
    );
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Значок листа',
      barrierColor: Colors.black45,
      transitionDuration: Duration.zero,
      pageBuilder: (ctx, _, __) => FocusScope(
        autofocus: true,
        child: Shortcuts(
          shortcuts: const <ShortcutActivator, Intent>{
            SingleActivator(LogicalKeyboardKey.escape): DismissIntent(),
          },
          child: Actions(
            actions: <Type, Action<Intent>>{
              DismissIntent: CallbackAction<DismissIntent>(
                onInvoke: (_) {
                  Navigator.pop(ctx);
                  return null;
                },
              ),
            },

            child: Center(
              child: Material(
                color: solidBg,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: BorderSide(
                    color: accent.withOpacity(0.45),
                    width: 1.4,
                  ),
                ),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 360),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Значок листа (Tab / Enter)',
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w600,
                                color: _atm.textMain,
                              ),
                            ),
                            const Spacer(),
                            IconButton(
                              constraints: const BoxConstraints(),
                              padding: EdgeInsets.zero,
                              onPressed: () => Navigator.pop(ctx),
                              icon: Icon(Icons.close_rounded,
                                  size: 18, color: _atm.textDim),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        FocusTraversalGroup(
                          policy: OrderedTraversalPolicy(),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              SizedBox(
                                height: 185,
                                child: GridView.builder(
                                  itemCount: quickEmojis.length,
                                  gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 7,
                                    mainAxisSpacing: 8,
                                    crossAxisSpacing: 8,
                                  ),
                                  itemBuilder: (_, idx) {
                                    final e = quickEmojis[idx];
                                    void selectEmoji() {
                                      setState(() => note.emoji = e);
                                      _saveData();
                                      playSound('audio-volume-change');
                                      Navigator.pop(ctx);
                                    }

                                    return FocusableActionDetector(
                                      autofocus: idx == 0,
                                      shortcuts:
                                          const <ShortcutActivator, Intent>{
                                        SingleActivator(
                                            LogicalKeyboardKey.enter):
                                            ActivateIntent(),
                                        SingleActivator(
                                            LogicalKeyboardKey.numpadEnter):
                                            ActivateIntent(),
                                        SingleActivator(
                                            LogicalKeyboardKey.space):
                                            ActivateIntent(),
                                      },
                                      actions: <Type, Action<Intent>>{
                                        ActivateIntent:
                                            CallbackAction<ActivateIntent>(
                                          onInvoke: (_) {
                                            selectEmoji();
                                            return null;
                                          },
                                        ),
                                      },
                                      child: Builder(
                                        builder: (itemCtx) {
                                          final hasFocus =
                                              Focus.of(itemCtx).hasFocus;
                                          return InkWell(
                                            borderRadius:
                                                BorderRadius.circular(9),
                                            onTap: selectEmoji,
                                            child: DecoratedBox(
                                              decoration: BoxDecoration(
                                                color: hasFocus
                                                    ? accent.withOpacity(0.24)
                                                    : _atm.surfaceHigh,
                                                borderRadius:
                                                    BorderRadius.circular(9),
                                                border: Border.all(
                                                  color: hasFocus
                                                      ? accent
                                                      : accent
                                                          .withOpacity(0.16),
                                                  width: hasFocus ? 1.8 : 0.8,
                                                ),
                                              ),
                                              child: Center(
                                                child: Text(
                                                  e,
                                                  style: TextStyle(
                                                    fontSize: 18.5,
                                                    color: _atm.textMain,
                                                    height: 1.15,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      ),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(height: 12),
                              Divider(
                                height: 1,
                                color: _atm.hairline.withOpacity(0.12),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                'SVG-значки',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: _atm.textDim,
                                ),
                              ),
                              const SizedBox(height: 8),
                              GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: _customSvgIcons.length,
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 7,
                                  mainAxisSpacing: 8,
                                  crossAxisSpacing: 8,
                                ),
                                itemBuilder: (_, idx) {
                                  final svgPath = _customSvgIcons[idx];
                                  void selectSvg() {
                                    setState(() => note.emoji = 'svg:$svgPath');
                                    _saveData();
                                    playSound('audio-volume-change');
                                    Navigator.pop(ctx);
                                  }

                                  return FocusableActionDetector(
                                    shortcuts:
                                        const <ShortcutActivator, Intent>{
                                      SingleActivator(LogicalKeyboardKey.enter):
                                          ActivateIntent(),
                                      SingleActivator(
                                          LogicalKeyboardKey.numpadEnter):
                                          ActivateIntent(),
                                      SingleActivator(LogicalKeyboardKey.space):
                                          ActivateIntent(),
                                    },
                                    actions: <Type, Action<Intent>>{
                                      ActivateIntent:
                                          CallbackAction<ActivateIntent>(
                                        onInvoke: (_) {
                                          selectSvg();
                                          return null;
                                        },
                                      ),
                                    },
                                     child: Builder(
                                      builder: (itemCtx) {
                                        final hasFocus =
                                            Focus.of(itemCtx).hasFocus;
                                        return InkWell(
                                          borderRadius:
                                              BorderRadius.circular(9),
                                          onTap: selectSvg,
                                          child: DecoratedBox(
                                            decoration: BoxDecoration(
                                              color: hasFocus
                                                  ? accent.withOpacity(0.24)
                                                  : _atm.surfaceHigh,
                                              borderRadius:
                                                  BorderRadius.circular(9),
                                              border: Border.all(
                                                color: hasFocus
                                                    ? accent
                                                    : accent.withOpacity(0.16),
                                                width: hasFocus ? 1.8 : 0.8,
                                              ),
                                            ),
                                            child: Center(
                                              child: SvgPicture.asset(
                                                svgPath,
                                                width: 19,
                                                height: 19,
                                                colorFilter: ColorFilter.mode(
                                                  accent,
                                                  BlendMode.srcIn,
                                                ),
                                              ),
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }



  void _showEditorEmojiPicker(Color accent) {
    final solidBg = _atm.isLight
        ? const Color(0xFFFFFFFF)
        : const Color(0xFF1A221F);

    const groups = <String, List<String>>{
      'Природа': [
        '🍃', '🌿', '🌱', '🍀', '🌲', '🌳', '🌴', '🌵',
        '🌸', '🌺', '🌻', '🌷', '🍁', '🍂', '🌾', '🪴',
        '❄️', '🌊', '💧', '🔥', '⚡', '☀️', '🌙', '⭐',
        '✨', '🌟', '🌈', '☁️', '⛰️', '🌋', '🪐', '🌍',
      ],
      'IT и код': [
        '🧑‍💻', '💻', '🖥️', '⌨️', '🖱️', '📟', '🧮', '💾',
        '💿', '📱', '🔌', '🔋', '📡', '🛰️', '🌐', '🔗',
        '🔀', '🔁', '🐛', '🏗️', '🧱', '⚙️', '🛠️', '🔧',
        '🔨', '🪛', '🔩', '🧲', '🧪', '🔬', '🧬', '🤖',
        '👾', '🕹️', '🛡️', '🔒', '🧩', '🔑', '🛡️', '📶',
      ],
      'Офис': [
        '📁', '📋', '📊', '📈', '📅', '📌', '📎', '🔖',
        '✏️', '🖋️', '📚', '📓', '💼', '🏢', '📬', '📦',
        '✅', '❌', '⚠️', '❓', '💬', '📢', '🔔', '🚀',
        '☕', '🍵', '🏆', '⭐', '💎', '🩷', '🧡', '🔖',
      ],

      'Фокус': [
        '🎯', '🧠', '🎧', '🔕', '🔇', '👁️', '🔍', '🔎',
        '⏳', '⌛', '⏱️', '⏲️', '⏰', '🧭', '⚡', '🔥',
        '💡', '✨', '💎', '♟️', '🧩', '🔒', '🛡️', '📌',
        '📍', '🔦', '📡', '⚓', '🛑', '✂️', '🔑', '✅',
      ],
      'Бизнес': [
        '🤝', '💼', '💎', '🚀', '🎯', '📊', '📈', '💹',
        '💰', '💵', '💳', '🧾', '🏦', '🏢', '⚖️', '🛡️',
        '🔑', '📢', '📣', '🔔', '📬', '🗂️', '📋', '⏱️',
        '🧭', '🌍', '🏆', '⭐', '🔥', '💡', '🧩', '♻️',
      ],


    };

    final keys = groups.keys.toList();
    int selectedTab = 0;

    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Значки',
      barrierColor: Colors.black54,
      transitionDuration: Duration.zero,
      pageBuilder: (ctx, _, __) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          final currentList = groups[keys[selectedTab]]!;
          return Center(
            child: Material(
              color: solidBg,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
                side: BorderSide(color: accent.withOpacity(0.5), width: 1.4),
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.emoji_emotions_outlined,
                              size: 18, color: accent),
                          const SizedBox(width: 8),
                          Text(
                            'Вставить значок',
                            style: TextStyle(
                              fontSize: 15.5,
                              fontWeight: FontWeight.w600,
                              color: _atm.textMain,
                            ),
                          ),
                          const Spacer(),
                          GestureDetector(
                            onTap: () => Navigator.pop(ctx),
                            child: Icon(Icons.close_rounded,
                                size: 19, color: _atm.textDim),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(keys.length, (i) {
                            final active = i == selectedTab;
                            return Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: GestureDetector(
                                onTap: () =>
                                    setDialogState(() => selectedTab = i),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: active
                                        ? accent.withOpacity(0.2)
                                        : _atm.surfaceHigh,
                                    borderRadius: BorderRadius.circular(9),
                                    border: Border.all(
                                      color: active
                                          ? accent.withOpacity(0.6)
                                          : Colors.transparent,
                                    ),
                                  ),
                                  child: Text(
                                    keys[i],
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: active
                                          ? FontWeight.w600
                                          : FontWeight.w400,
                                      color: active ? accent : _atm.textDim,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                      const SizedBox(height: 14),
                      SizedBox(
                        height: 190,
                        child: MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: GridView.builder(
                            itemCount: currentList.length,
                            cacheExtent: 0,
                            addRepaintBoundaries: true,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 8,
                              mainAxisSpacing: 8,
                              crossAxisSpacing: 8,
                            ),
                            itemBuilder: (_, idx) {
                              final e = currentList[idx];
                              return GestureDetector(
                                behavior: HitTestBehavior.opaque,
                                onTap: () {
                                  Navigator.pop(ctx);
                                  _insertEmoji(e);
                                },
                                child: DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: _atm.surfaceHigh,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color: accent.withOpacity(0.16),
                                      width: 0.8,
                                    ),
                                  ),
                                  child: Center(
                                    child: Text(
                                      e,
                                      style: TextStyle(
                                        fontSize: 18.5,
                                        color: _atm.textMain,
                                        height: 1.15,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Divider(
                        height: 1,
                        color: _atm.hairline.withOpacity(0.12),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'SVG-значки',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                          color: _atm.textDim,
                        ),
                      ),
                      const SizedBox(height: 8),
                      MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: _customSvgIcons.length,
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 8,
                            mainAxisSpacing: 8,
                            crossAxisSpacing: 8,
                          ),
                          itemBuilder: (_, idx) {
                            final svgPath = _customSvgIcons[idx];
                            return GestureDetector(
                              behavior: HitTestBehavior.opaque,
                              onTap: () {
                                Navigator.pop(ctx);
                                _insertEmoji(String.fromCharCode(0xE000 + idx));
                              },
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  color: _atm.surfaceHigh,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: accent.withOpacity(0.16),
                                    width: 0.8,
                                  ),
                                ),
                                child: Center(
                                  child: SvgPicture.asset(
                                    svgPath,
                                    width: 19,
                                    height: 19,
                                    colorFilter: ColorFilter.mode(
                                      accent,
                                      BlendMode.srcIn,
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }




  void _insertEmoji(String emoji) {
    _insertSmartSnippet(emoji);
  }

  void _insertLinkTemplate() {
    _insertSmartSnippet('[Название ссылки](https://)', cursorBackOffset: 1);
  }


  void _insertBulletItem() {
    final ctrl = (_chunkCtrls.isNotEmpty && _activeChunkIdx < _chunkCtrls.length)
        ? _chunkCtrls[_activeChunkIdx]
        : _bodyCtrl;
    final text = ctrl.text;
    final sel = ctrl.selection;
    final pos = sel.isValid && sel.start >= 0 ? sel.start : text.length;
    final prefix = (pos > 0 && text[pos - 1] != '\n') ? '\n- ' : '- ';
    final updated = text.replaceRange(pos, pos, prefix);
    ctrl.value = TextEditingValue(
      text: updated,
      selection: TextSelection.collapsed(offset: pos + prefix.length),
    );
    if (_chunkCtrls.isNotEmpty) _syncChunksToBody();
  }


  void _toggleHeading({required int level}) {
    final prefix = level == 1 ? '# ' : '## ';
    final ctrl = _activeEditorCtrl();
    final text = ctrl.text;
    final sel = ctrl.selection;

    if (!sel.isValid || sel.isCollapsed) {
      _insertLineSnippet(prefix);
      return;
    }

    final start = sel.start < sel.end ? sel.start : sel.end;
    final end = sel.start < sel.end ? sel.end : sel.start;

    final lineStart = start == 0 ? 0 : text.lastIndexOf('\n', start - 1) + 1;
    final nextNewline = text.indexOf('\n', end);
    final lineEnd = nextNewline == -1 ? text.length : nextNewline;

    final selectedBlock = text.substring(lineStart, lineEnd);
    final lines = selectedBlock.split('\n');

    final updatedLines = lines.map((line) {
      if (line.trim().isEmpty) return line;
      final trimmedLeft = line.trimLeft();
      // Если уже стоит такой же заголовок — снимаем его
      if (trimmedLeft.startsWith(prefix)) {
        return trimmedLeft.substring(prefix.length);
      }
      // Очищаем другой заголовок (# / ## / ###) или маркер списка и ставим нужный
      final cleaned = trimmedLeft
          .replaceFirst(RegExp(r'^(?:#{1,6}\s+|[-*•]\s+|\d+\.\s+)'), '');
      return '$prefix$cleaned';
    }).toList();

    final replacement = updatedLines.join('\n');
    final newText = text.replaceRange(lineStart, lineEnd, replacement);

    ctrl.value = TextEditingValue(
      text: newText,
      selection: TextSelection(
        baseOffset: lineStart,
        extentOffset: lineStart + replacement.length,
      ),
    );
    _syncChunksToBody();
  }





  void _toggleInlineTag() {
    final ctrl = _activeEditorCtrl();
    final text = ctrl.text;
    final sel = ctrl.selection;

    if (!sel.isValid || sel.isCollapsed) {
      _insertEmoji('#');
      return;
    }

    final start = sel.start < sel.end ? sel.start : sel.end;
    final end = sel.start < sel.end ? sel.end : sel.start;
    final selected = text.substring(start, end).trim();

    if (selected.isEmpty) {
      _insertEmoji('#');
      return;
    }

    // Если выделение уже начинается с # — убираем решётку
    if (selected.startsWith('#') && selected.length > 1) {
      final untagged = selected.substring(1);
      ctrl.value = TextEditingValue(
        text: text.replaceRange(start, end, untagged),
        selection: TextSelection(
          baseOffset: start,
          extentOffset: start + untagged.length,
        ),
      );
      _syncChunksToBody();
      return;
    }

    // Если # стоит прямо перед выделением — тоже убираем
    if (start >= 1 && text[start - 1] == '#') {
      ctrl.value = TextEditingValue(
        text: text.replaceRange(start - 1, end, selected),
        selection: TextSelection(
          baseOffset: start - 1,
          extentOffset: start - 1 + selected.length,
        ),
      );
      _syncChunksToBody();
      return;
    }

    // Заменяем пробелы внутри на _ и ограничиваем длину тега до 32 символов
    var normalized = selected.replaceAll(RegExp(r'\s+'), '_');
    if (normalized.length > 32) {
      normalized = normalized.substring(0, 32);
    }

    final needLeadingSpace = start > 0 &&
        !RegExp(r'[\s(\[{"\x27]').hasMatch(text[start - 1]);
    final prefix = needLeadingSpace ? ' #' : '#';
    final tagged = '$prefix$normalized';

    ctrl.value = TextEditingValue(
      text: text.replaceRange(start, end, tagged),
      selection: TextSelection(
        baseOffset: start + prefix.length,
        extentOffset: start + tagged.length,
      ),
    );
    _syncChunksToBody();
  }





  void _toggleCodeBlock() {
    final text = _bodyCtrl.text;
    final sel = _bodyCtrl.selection;

    if (!sel.isValid || sel.isCollapsed) {
      _insertCodeTemplate();
      return;
    }

    final start = sel.start < sel.end ? sel.start : sel.end;
    final end = sel.start < sel.end ? sel.end : sel.start;
    final selected = text.substring(start, end);

    if (selected.trim().isEmpty) {
      _insertCodeTemplate();
      return;
    }

    // Если выделение уже обёрнуто в ```...``` — снимаем обёртку
    final trimmed = selected.trim();
    if (trimmed.startsWith('```') && trimmed.endsWith('```') && trimmed.length > 6) {
      final lines = trimmed.split('\n');
      if (lines.length >= 2) {
        final inner = lines.sublist(1, lines.length - 1).join('\n');
        _bodyCtrl.value = TextEditingValue(
          text: text.replaceRange(start, end, inner),
          selection: TextSelection(
            baseOffset: start,
            extentOffset: start + inner.length,
          ),
        );
        return;
      }
    }

    final prefix = (start > 0 && text[start - 1] != '\n') ? '\n```dart\n' : '```dart\n';
    final suffix = (end < text.length && text[end] != '\n') ? '\n```\n' : '\n```';
    final wrapped = '$prefix$selected$suffix';

    _bodyCtrl.value = TextEditingValue(
      text: text.replaceRange(start, end, wrapped),
      selection: TextSelection(
        baseOffset: start + prefix.length,
        extentOffset: start + prefix.length + selected.length,
      ),
    );
  }




  void _toggleCalloutBlock() {
    final ctrl = _activeEditorCtrl();
    final text = ctrl.text;
    final sel = ctrl.selection;

    if (!sel.isValid || sel.isCollapsed) {
      _insertLineSnippet('=*  *=');
      return;
    }

    final start = sel.start < sel.end ? sel.start : sel.end;
    final end = sel.start < sel.end ? sel.end : sel.start;
    final selected = text.substring(start, end).trim();

    if (selected.isEmpty) {
      _insertLineSnippet('=*  *=');
      return;
    }

    // Если выделение уже обёрнуто в (=* ... *=) — снимаем обёртку
    if (selected.startsWith('=*') &&
        selected.endsWith('*=') &&
        selected.length > 4) {
      final unwrapped = selected.substring(2, selected.length - 2).trim();
      ctrl.value = TextEditingValue(
        text: text.replaceRange(start, end, unwrapped),
        selection: TextSelection(
          baseOffset: start,
          extentOffset: start + unwrapped.length,
        ),
      );
      _syncChunksToBody();
      return;
    }

    // Оборачиваем выделенный текст в =* ... *=
    final wrapped = '=* $selected *=';
    ctrl.value = TextEditingValue(
      text: text.replaceRange(start, end, wrapped),
      selection: TextSelection(
        baseOffset: start + 3,
        extentOffset: start + 3 + selected.length,
      ),
    );
    _syncChunksToBody();
  }



  TextEditingController _activeEditorCtrl() {
    if (_chunkCtrls.isNotEmpty) {
      final safeIdx = _activeChunkIdx.clamp(0, _chunkCtrls.length - 1);
      return _chunkCtrls[safeIdx];
    }
    return _bodyCtrl;
  }

  void _toggleInlineMarker() {
    final ctrl = _activeEditorCtrl();
    final text = ctrl.text;
    final sel = ctrl.selection;

    if (!sel.isValid || sel.isCollapsed) {
      _insertEmoji('**текст**');
      return;
    }

    final start = sel.start < sel.end ? sel.start : sel.end;
    final end = sel.start < sel.end ? sel.end : sel.start;
    final selected = text.substring(start, end);

    // Если выделение уже включает звёздочки (**текст**) — снимаем их
    if (selected.startsWith('**') &&
        selected.endsWith('**') &&
        selected.length > 4) {
      final unwrapped = selected.substring(2, selected.length - 2);
      ctrl.value = TextEditingValue(
        text: text.replaceRange(start, end, unwrapped),
        selection: TextSelection(
          baseOffset: start,
          extentOffset: start + unwrapped.length,
        ),
      );
      _syncChunksToBody();
      return;
    }

    // Если звёздочки стоят сразу снаружи выделенного текста — тоже снимаем их
    if (start >= 2 &&
        end + 2 <= text.length &&
        text.substring(start - 2, start) == '**' &&
        text.substring(end, end + 2) == '**') {
      ctrl.value = TextEditingValue(
        text: text.replaceRange(start - 2, end + 2, selected),
        selection: TextSelection(
          baseOffset: start - 2,
          extentOffset: start - 2 + selected.length,
        ),
      );
      _syncChunksToBody();
      return;
    }

    // Иначе оборачиваем выделенный текст в **...**
    final wrapped = '**$selected**';
    ctrl.value = TextEditingValue(
      text: text.replaceRange(start, end, wrapped),
      selection: TextSelection(
        baseOffset: start + 2,
        extentOffset: start + 2 + selected.length,
      ),
    );
    _syncChunksToBody();
  }

  void _toggleSelectedLinesList({required bool numbered}) {
    final ctrl = _activeEditorCtrl();
    final text = ctrl.text;
    final sel = ctrl.selection;

    if (!sel.isValid || sel.isCollapsed) {
      if (numbered) {
        _insertNumberedItem();
      } else {
        _insertLineSnippet('- ');
      }
      return;
    }

    final start = sel.start < sel.end ? sel.start : sel.end;
    final end = sel.start < sel.end ? sel.end : sel.start;

    final lineStart = start == 0 ? 0 : text.lastIndexOf('\n', start - 1) + 1;
    final nextNewline = text.indexOf('\n', end);
    final lineEnd = nextNewline == -1 ? text.length : nextNewline;

    final selectedBlock = text.substring(lineStart, lineEnd);
    final lines = selectedBlock.split('\n');

    int counter = 1;
    final updatedLines = lines.map((line) {
      if (line.trim().isEmpty) return line;
      final cleaned = line
          .replaceFirst(RegExp(r'^\s*(?:[-*•]\s+|\d+\.\s+)'), '')
          .trimLeft();
      if (numbered) {
        return '${counter++}. $cleaned';
      } else {
        return '- $cleaned';
      }
    }).toList();

    final replacement = updatedLines.join('\n');
    final newText = text.replaceRange(lineStart, lineEnd, replacement);

    ctrl.value = TextEditingValue(
      text: newText,
      selection: TextSelection(
        baseOffset: lineStart,
        extentOffset: lineStart + replacement.length,
      ),
    );
    _syncChunksToBody();
  }







  void _insertNumberedItem() {
    final ctrl = (_chunkCtrls.isNotEmpty && _activeChunkIdx < _chunkCtrls.length)
        ? _chunkCtrls[_activeChunkIdx]
        : _bodyCtrl;
    final text = ctrl.text;
    final sel = ctrl.selection;
    final pos = sel.isValid && sel.start >= 0 ? sel.start : text.length;

    int nextNum = 1;
    final before = text.substring(0, pos);
    final prevLines = before.split('\n');
    for (int i = prevLines.length - 1; i >= 0; i--) {
      final line = prevLines[i].trim();
      if (line.isEmpty) continue;
      final m = RegExp(r'^(\d+)\.').firstMatch(line);
      if (m != null) {
        nextNum = (int.tryParse(m.group(1)!) ?? 0) + 1;
      }
      break;
    }

    final prefix =
        (pos > 0 && text[pos - 1] != '\n') ? '\n$nextNum. ' : '$nextNum. ';
    final updated = text.replaceRange(pos, pos, prefix);
    ctrl.value = TextEditingValue(
      text: updated,
      selection: TextSelection.collapsed(offset: pos + prefix.length),
    );
    if (_chunkCtrls.isNotEmpty) _syncChunksToBody();
  }



  Future<Directory> _ensureImagesDir() async {
    final home = Platform.environment['HOME'] ?? '/tmp';
    final dir = Directory('$home/.nan_leaf_images');
    if (!await dir.exists()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

   Future<void> _pickAndInsertImage() async {
    String? pickedPath;
    try {
      final res = await Process.run('zenity', [
        '--file-selection',
        '--title=Выберите изображение для листа',
        '--file-filter=Изображения (PNG, JPG, WebP, GIF, SVG) | *.png *.jpg *.jpeg *.webp *.gif *.svg *.PNG *.JPG *.JPEG *.WEBP *.GIF *.SVG',
      ]);
      if (res.exitCode == 0) {
        pickedPath = res.stdout.toString().trim();
      }
    } catch (_) {
      try {
        final res = await Process.run('kdialog', [
          '--getopenfilename',
          Platform.environment['HOME'] ?? '.',
          '*.png *.jpg *.jpeg *.webp *.gif *.svg|Изображения',
        ]);
        if (res.exitCode == 0) {
          pickedPath = res.stdout.toString().trim();
        }
      } catch (_) {}
    }

    if (pickedPath == null || pickedPath.isEmpty) return;
    final srcFile = File(pickedPath);
    if (!await srcFile.exists()) return;

    final imagesDir = await _ensureImagesDir();
    final origName = pickedPath.split('/').last;
    final ext = origName.contains('.') ? '.${origName.split('.').last}' : '.png';
    final savedName =
        'img_${DateTime.now().millisecondsSinceEpoch}$ext';
    final destPath = '${imagesDir.path}/$savedName';
    await srcFile.copy(destPath);

    final snippet = '\n![$origName]($destPath)\n';
    _insertMediaBlock(snippet);
    playSound('audio-volume-change');
  }

  Future<void> _pickAndInsertVideo() async {
    String? pickedPath;
    try {
      final res = await Process.run('zenity', [
        '--file-selection',
        '--title=Выберите видеофайл для листа',
        '--file-filter=Видео (MP4, MKV, WebM, MOV, AVI) | *.mp4 *.mkv *.webm *.mov *.avi *.MP4 *.MKV *.WEBM *.MOV *.AVI',
      ]);
      if (res.exitCode == 0) {
        pickedPath = res.stdout.toString().trim();
      }
    } catch (_) {
      try {
        final res = await Process.run('kdialog', [
          '--getopenfilename',
          Platform.environment['HOME'] ?? '.',
          '*.mp4 *.mkv *.webm *.mov *.avi|Видеофайлы',
        ]);
        if (res.exitCode == 0) {
          pickedPath = res.stdout.toString().trim();
        }
      } catch (_) {}
    }

    if (pickedPath == null || pickedPath.isEmpty) return;
    final srcFile = File(pickedPath);
    if (!await srcFile.exists()) return;

    final snippet = '\n$pickedPath\n';
    _insertMediaBlock(snippet);
    playSound('audio-volume-change');
  }

  void _showFullImagePreview(String path, String alt) {
    final file = File(path);
    if (!file.existsSync()) return;
    final isSvg = path.toLowerCase().endsWith('.svg');

    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withOpacity(0.84),
      builder: (ctx) => Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => Navigator.pop(ctx),
              child: InteractiveViewer(
                minScale: 0.5,
                maxScale: 6.0,
                boundaryMargin: const EdgeInsets.all(160),
                child: Center(
                  child: GestureDetector(
                    onTap: () {},
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: isSvg
                          ? SvgPicture.file(file, fit: BoxFit.contain)
                          : Image.file(file, fit: BoxFit.contain),
                    ),
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 20,
            right: 24,
            child: Material(
              color: Colors.black54,
              shape: const CircleBorder(),
              child: IconButton(
                tooltip: 'Закрыть (Esc)',
                onPressed: () => Navigator.pop(ctx),
                icon: const Icon(Icons.close_rounded,
                    color: Colors.white, size: 22),
              ),
            ),
          ),
        ],
      ),
    );
  }







  Future<void> _openSketchBoardDialog({
    SketchData? initialSketch,
    int? replaceStart,
    int? replaceEnd,
  }) async {
    final strokes = List<SketchStroke>.from(initialSketch?.strokes ?? []);
    final redoStack = <SketchStroke>[];
    SketchStroke? currentStroke;
    SketchStroke? draggedStroke;
    Offset? lastDragPos;
    SketchTool selectedTool = SketchTool.pen;
    int selectedColorIdx = 0;
    double strokeWidth = 2.8;
    bool showGrid = true;
    final palette = getSketchPalette(_atm);
    _isSketchBoardOpen = true;
    SketchData? result;

       try {
      result = await showDialog<SketchData>(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => StatefulBuilder(
          builder: (ctx, setBoardState) {
            _sketchUndoCallback = strokes.isEmpty
                ? null
                : () => setBoardState(() {
                      redoStack.add(strokes.removeLast());
                    });
            _sketchRedoCallback = redoStack.isEmpty
                ? null
                : () => setBoardState(() {
                      strokes.add(redoStack.removeLast());
                    });
                    
            const allTools = [
              SketchTool.pen,
              SketchTool.line,
              SketchTool.arrow,
              SketchTool.rect,
              SketchTool.circle,
              SketchTool.text,
              SketchTool.move,
              SketchTool.eraser,
            ];
            _sketchSelectToolCallback = (idx) {
              if (idx >= 0 && idx < allTools.length) {
                setBoardState(() => selectedTool = allTools[idx]);
              }
            };
                    

            double distToSegment(Offset p, Offset a, Offset b) {
              final ab = b - a;
              final lenSq = ab.dx * ab.dx + ab.dy * ab.dy;
              if (lenSq == 0) return (p - a).distance;
              final t = (((p.dx - a.dx) * ab.dx + (p.dy - a.dy) * ab.dy) / lenSq)
                  .clamp(0.0, 1.0);
              final proj = Offset(a.dx + t * ab.dx, a.dy + t * ab.dy);
              return (p - proj).distance;
            }

            bool hitStroke(SketchStroke s, Offset pos) {
              const radius = 28.0;
              if (s.containsPoint(pos)) return true;
              if (s.points.isEmpty) return false;

              if (s.tool == SketchTool.circle && s.points.length >= 2) {
                final rect = Rect.fromPoints(s.points.first, s.points.last);
                final center = rect.center;
                final rx = rect.width / 2;
                final ry = rect.height / 2;
                if (rx > 1 && ry > 1) {
                  final dx = (pos.dx - center.dx) / (rx + radius);
                  final dy = (pos.dy - center.dy) / (ry + radius);
                  if (dx * dx + dy * dy <= 1.0) return true;
                }
              }

              if (s.tool == SketchTool.rect && s.points.length >= 2) {
                final rect = Rect.fromPoints(s.points.first, s.points.last)
                    .inflate(radius);
                if (rect.contains(pos)) return true;
              }

              if (s.points.length == 1) {
                return (s.points.first - pos).distance <= radius;
              }

              for (int i = 0; i < s.points.length - 1; i++) {
                if (distToSegment(pos, s.points[i], s.points[i + 1]) <=
                    radius + s.width / 2) {
                  return true;
                }
              }
              return false;
            }

            void eraseAt(Offset pos) {
              final before = strokes.length;
              final remaining =
                  strokes.where((s) => !hitStroke(s, pos)).toList();
              if (remaining.length != before) {
                setBoardState(() {
                  strokes
                    ..clear()
                    ..addAll(remaining);
                });
              }
            }

            Future<void> addTextAt(Offset pos) async {
              final txtCtrl = TextEditingController();
              final entered = await showDialog<String>(
                context: ctx,
                builder: (tCtx) => AlertDialog(
                  backgroundColor: _atm.surfaceHigh,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                    side: BorderSide(color: _atm.leafTint.withOpacity(0.35)),
                  ),
                  title: Text('Подпись на холсте',
                      style: TextStyle(fontSize: 16, color: _atm.textMain)),
                  content: TextField(
                    controller: txtCtrl,
                    autofocus: true,
                    maxLines: 3,
                    minLines: 1,
                    style: TextStyle(color: _atm.textMain, fontSize: 15),
                    decoration: InputDecoration(
                      hintText: 'Введите текст...',
                      hintStyle: TextStyle(color: _atm.textDim),
                    ),
                    onSubmitted: (val) => Navigator.pop(tCtx, val.trim()),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(tCtx),
                      child: Text('Отмена',
                          style: TextStyle(color: _atm.textDim)),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _atm.leafTint.withOpacity(0.22),
                        foregroundColor: _atm.leafTint,
                        elevation: 0,
                      ),
                      onPressed: () =>
                          Navigator.pop(tCtx, txtCtrl.text.trim()),
                      child: const Text('Добавить'),
                    ),
                  ],
                ),
              );
              if (entered != null && entered.isNotEmpty) {
                redoStack.clear();
                setBoardState(() {
                  strokes.add(SketchStroke(
                    tool: SketchTool.text,
                    colorIndex: selectedColorIdx,
                    width: strokeWidth,
                    points: [pos],
                    text: entered,
                  ));
                });
              }
            }






          return Dialog(
            backgroundColor: _atm.surface,
            insetPadding: const EdgeInsets.all(24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
              side: BorderSide(color: _atm.leafTint.withOpacity(0.32)),
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 880, maxHeight: 640),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.draw_rounded,
                            size: 20, color: _atm.leafTint),
                        const SizedBox(width: 8),
                        Text(
                          'Доска скетчей',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            color: _atm.textMain,
                          ),
                        ),
                        const Spacer(),
                        IconButton(
                          tooltip: 'Сетка точек',
                          onPressed: () =>
                              setBoardState(() => showGrid = !showGrid),
                          icon: Icon(
                            Icons.grid_on_rounded,
                            size: 19,
                            color: showGrid ? _atm.leafTint : _atm.textDim,
                          ),
                        ),
                        IconButton(
                          tooltip: 'Отменить штрих',
                          onPressed: strokes.isEmpty
                              ? null
                              : () => setBoardState(() {
                                    redoStack.add(strokes.removeLast());
                                  }),
                          icon: Icon(Icons.undo_rounded,
                              size: 20,
                              color: strokes.isEmpty
                                  ? _atm.textDim.withOpacity(0.35)
                                  : _atm.textMain),
                        ),
                        IconButton(
                          tooltip: 'Вернуть штрих',
                          onPressed: redoStack.isEmpty
                              ? null
                              : () => setBoardState(() {
                                    strokes.add(redoStack.removeLast());
                                  }),
                          icon: Icon(Icons.redo_rounded,
                              size: 20,
                              color: redoStack.isEmpty
                                  ? _atm.textDim.withOpacity(0.35)
                                  : _atm.textMain),
                        ),
                        IconButton(
                          tooltip: 'Очистить холст',
                          onPressed: strokes.isEmpty
                              ? null
                              : () => setBoardState(() {
                                    redoStack.clear();
                                    strokes.clear();
                                  }),
                          icon: Icon(Icons.delete_sweep_outlined,
                              size: 20, color: _atm.textDim),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 6,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                          ...[
                            (SketchTool.pen, Icons.gesture_rounded, 'Перо'),
                            (
                              SketchTool.line,
                              Icons.horizontal_rule_rounded,
                              'Линия'
                            ),
                            (
                              SketchTool.arrow,
                              Icons.north_east_rounded,
                              'Стрелка'
                            ),
                            (
                              SketchTool.rect,
                              Icons.crop_square_rounded,
                              'Блок'
                            ),
                            (SketchTool.circle, Icons.circle_outlined, 'Круг'),
                            (SketchTool.text, Icons.title_rounded, 'Текст'),
                            (
                              SketchTool.move,
                              Icons.open_with_rounded,
                              'Двигать'
                            ),
                            (
                              SketchTool.eraser,
                              Icons.auto_fix_normal_rounded,
                              'Ластик'
                            ),
                          ].map((item) {
                        
                            final active = selectedTool == item.$1;
                            return Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(11),
                                onTap: () =>
                                    setBoardState(() => selectedTool = item.$1),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: active
                                        ? _atm.leafTint.withOpacity(0.2)
                                        : _atm.surfaceHigh,
                                    borderRadius: BorderRadius.circular(11),
                                    border: Border.all(
                                      color: active
                                          ? _atm.leafTint.withOpacity(0.55)
                                          : Colors.transparent,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [                                     
                                      Icon(item.$2,
                                          size: 16,
                                          color: active
                                              ? _atm.leafTint
                                              : _atm.textDim),
                                      const SizedBox(width: 5),
                                      Text(
                                        item.$3,
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          color: active
                                              ? _atm.leafTint
                                              : _atm.textMain,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),

                        ],
                      ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 10,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: _atm.surfaceHigh,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: _atm.hairline.withOpacity(0.07),
                            ),
                          ),
                          child: Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: List.generate(palette.length, (idx) {
                              final active = selectedColorIdx == idx;
                              return GestureDetector(
                                onTap: () => setBoardState(() {
                                  selectedColorIdx = idx;
                                  if (selectedTool == SketchTool.eraser) {
                                    selectedTool = SketchTool.pen;
                                  }
                                }),
                                child: Container(
                                  width: active ? 22 : 18,
                                  height: active ? 22 : 18,
                                  decoration: BoxDecoration(
                                    color: palette[idx],
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: active
                                          ? _atm.leafTint
                                          : _atm.hairline.withOpacity(0.25),
                                      width: active ? 2.2 : 1.0,
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: _atm.surfaceHigh,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: _atm.hairline.withOpacity(0.07),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Размер:',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: _atm.textDim,
                                ),
                              ),
                              const SizedBox(width: 6),
                              ...[1.6, 2.8, 4.4, 6.8].map((w) {
                                final active = (strokeWidth - w).abs() < 0.1;
                                return GestureDetector(
                                  onTap: () =>
                                      setBoardState(() => strokeWidth = w),
                                  child: Container(
                                    margin: const EdgeInsets.only(left: 5),
                                    width: 26,
                                    height: 26,
                                    decoration: BoxDecoration(
                                      color: active
                                          ? _atm.leafTint.withOpacity(0.22)
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        color: active
                                            ? _atm.leafTint.withOpacity(0.55)
                                            : Colors.transparent,
                                      ),
                                    ),
                                    child: Center(
                                      child: Container(
                                        width: (w * 2.1).clamp(4.0, 15.0),
                                        height: (w * 2.1).clamp(4.0, 15.0),
                                        decoration: BoxDecoration(
                                          color: active
                                              ? _atm.leafTint
                                              : _atm.textMain,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: Container(
                          decoration: BoxDecoration(
                            color: _atm.codeBg,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: _atm.hairline.withOpacity(0.1),
                            ),
                          ),
                          child: MouseRegion(
                            cursor: selectedTool == SketchTool.move
                                ? SystemMouseCursors.grab
                                : SystemMouseCursors.precise,
                            child: GestureDetector(
                              onTapDown: (details) {
                                if (selectedTool == SketchTool.eraser) {
                                  eraseAt(details.localPosition);
                                }
                              },
                              onTapUp: (details) {
                                if (selectedTool == SketchTool.text) {
                                  addTextAt(details.localPosition);
                                }
                              },
                              onPanStart: (details) {
                                final pos = details.localPosition;
                                if (selectedTool == SketchTool.text) return;
                                if (selectedTool == SketchTool.move) {
                                  for (int i = strokes.length - 1; i >= 0; i--) {
                                    if (strokes[i].containsPoint(pos)) {
                                      setBoardState(() {
                                        draggedStroke = strokes[i];
                                        lastDragPos = pos;
                                      });
                                      break;
                                    }
                                  }
                                  return;
                                }
                                if (selectedTool == SketchTool.eraser) {
                                  eraseAt(pos);
                                  return;
                                }
                                redoStack.clear();
                                setBoardState(() {
                                  currentStroke = SketchStroke(
                                    tool: selectedTool,
                                    colorIndex: selectedColorIdx,
                                    width: strokeWidth,
                                    points: [pos],
                                  );
                                });
                              },
                              onPanUpdate: (details) {
                                final pos = details.localPosition;
                                if (selectedTool == SketchTool.move) {
                                  if (draggedStroke != null &&
                                      lastDragPos != null) {
                                    final delta = pos - lastDragPos!;
                                    setBoardState(() {
                                      for (int i = 0;
                                          i < draggedStroke!.points.length;
                                          i++) {
                                        draggedStroke!.points[i] += delta;
                                      }
                                      lastDragPos = pos;
                                    });
                                  }
                                  return;
                                }
                                if (selectedTool == SketchTool.eraser) {
                                  eraseAt(pos);
                                  return;
                                }
                                if (currentStroke == null) return;
                                final pts = currentStroke!.points;
                                if (selectedTool == SketchTool.pen) {
                                  if (pts.isEmpty ||
                                      (pts.last - pos).distance >= 2.5) {
                                    setBoardState(() => pts.add(pos));
                                  }
                                } else {
                                  setBoardState(() {
                                    if (pts.length == 1) {
                                      pts.add(pos);
                                    } else {
                                      pts[pts.length - 1] = pos;
                                    }
                                  });
                                }
                              },
                              onPanEnd: (_) {
                                if (draggedStroke != null) {
                                  setBoardState(() {
                                    draggedStroke = null;
                                    lastDragPos = null;
                                  });
                                  return;
                                }
                                if (currentStroke != null) {
                                  setBoardState(() {
                                    strokes.add(currentStroke!);
                                    currentStroke = null;
                                  });
                                }
                              },
                              child: CustomPaint(
                                painter: SketchBoardPainter(
                                  strokes: strokes,
                                  activeStroke: currentStroke,
                                  selectedStroke: draggedStroke,
                                  atm: _atm,
                                  showGrid: showGrid,
                                ),
                                size: Size.infinite,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: Text('Отмена',
                              style: TextStyle(color: _atm.textDim)),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _atm.leafTint.withOpacity(0.2),
                            foregroundColor: _atm.leafTint,
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 18, vertical: 11),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(13),
                              side: BorderSide(
                                  color: _atm.leafTint.withOpacity(0.45)),
                            ),
                          ),
                          onPressed: () => Navigator.pop(
                            ctx,
                            SketchData(height: 290, strokes: strokes),
                          ),
                          icon: const Icon(Icons.check_rounded, size: 18),
                          label: const Text('Вставить в лист'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      );
                          
    } finally {
      _isSketchBoardOpen = false;
      _sketchUndoCallback = null;
      _sketchRedoCallback = null;
      _sketchSelectToolCallback = null;
    }

    if (result == null) return;

    final block = '\n:::sketch\n${result.encode()}\n:::\n';

    if (replaceStart != null && replaceEnd != null && _activeNote != null) {
      final updated = _bodyCtrl.text.replaceRange(
        replaceStart,
        replaceEnd,
        block.trim(),
      );
      setState(() {
        _bodyCtrl.text = updated;
        if (!_isEditing) {
          _activeNote!.body = updated;
          _activeNote!.updatedAt = DateTime.now().millisecondsSinceEpoch;
          _saveData();
        }
      });
    } else {
      _insertMediaBlock(block);
    }

    playSound('audio-volume-change');
  }





  void _insertLineSnippet(String snippet) {
    final activeText = _chunkCtrls.isEmpty
        ? _bodyCtrl.text
        : _chunkCtrls[_activeChunkIdx.clamp(0, _chunkCtrls.length - 1)].text;
    final needsNewline = activeText.isNotEmpty && !activeText.endsWith('\n');
    _insertSmartSnippet(needsNewline ? '\n$snippet' : snippet);
  }

  Future<void> _showAddCategoryDialog() async {
    final ctrl = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: _atm.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Новая категория',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w500),
        ),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          style: TextStyle(fontSize: 15.5, color: _atm.textMain),
          decoration: InputDecoration(
            hintText: 'Название раздела...',
            hintStyle: TextStyle(color: _atm.textDim),
          ),
          onSubmitted: (val) => Navigator.pop(ctx, val.trim()),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Отмена',
                style: TextStyle(color: _atm.textDim)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, ctrl.text.trim()),
            child: Text(
              'Создать',
              style: TextStyle(
                color: _atm.leafTint,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );

    if (name != null && name.isNotEmpty) {
      setState(() {
        if (!_categories.contains(name)) _categories.add(name);
        _selectedCategory = name;
      });
      _saveData();
    }
  }

  void _deleteCategory(String cat) {
    if (cat == 'Все') return;
    setState(() {
      _categories.remove(cat);
      final remaining = _categories.where((c) => c != 'Все').toList();
      final fallbackCat =
          remaining.isNotEmpty ? remaining.first : 'Без категории';
      for (final n in _notes) {
        if (n.category == cat) n.category = fallbackCat;
      }
      if (_selectedCategory == cat) _selectedCategory = 'Все';
    });
    playSound('audio-volume-change');
    _saveData();
  }



  Widget _buildReaderSideDrawer(LeafNote note) {
    final accent = LeafTheme.colorForCategory(note.category, _categories);
    final s = _fontScale;

    final hexAccent =
        '#${accent.value.toRadixString(16).substring(2).padLeft(6, '0')}';


    final headings = <({int level, String text, double ratio})>[];
    final lines = note.body.split('\n');
    bool inCodeBlock = false;
    for (int i = 0; i < lines.length; i++) {
      final line = lines[i].trim();
      if (line.startsWith('```')) {
        inCodeBlock = !inCodeBlock;
        continue;
      }
      if (inCodeBlock) continue;
      if (line.startsWith('## ')) {
        headings.add((
          level: 2,
          text: line.substring(3).trim(),
          ratio: lines.length > 1 ? i / (lines.length - 1) : 0.0,
        ));
      } else if (line.startsWith('# ')) {
        headings.add((
          level: 1,
          text: line.substring(2).trim(),
          ratio: lines.length > 1 ? i / (lines.length - 1) : 0.0,
        ));
      }
    }

    final tocSvg = '''
<svg xmlns="http://w3.org" viewBox="0 0 24 24" width="20" height="20">
  <path d="M12 3 C17 6, 18 12, 12 20 C6 12, 7 6, 12 3 Z" fill="$hexAccent" fill-opacity="0.16" stroke="$hexAccent" stroke-width="1.6"/>
  <line x1="12" y1="6" x2="12" y2="20" stroke="$hexAccent" stroke-width="1.5" stroke-linecap="round"/>
  <path d="M12 10 L15 8 M12 13 L9 11" stroke="$hexAccent" stroke-width="1.3" stroke-linecap="round"/>
</svg>
''';


    return Container(
      width: (260 * s).clamp(220.0, 380.0),
      padding: EdgeInsets.fromLTRB(16 * s, 16 * s, 16 * s, 14 * s),
      decoration: BoxDecoration(
        color: _atm.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: accent.withOpacity(0.24),
          width: 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              SvgPicture.string(tocSvg, width: 18 * s, height: 18 * s),
              SizedBox(width: 8 * s),
              Text(
                'Оглавление',
                style: TextStyle(
                  fontSize: 14.0 * s,
                  fontWeight: FontWeight.w700,
                  color: _atm.textMain,
                ),
              ),
              const Spacer(),
              Text(
                '${headings.length}',
                style: TextStyle(
                  fontSize: 12.5 * s,
                  fontWeight: FontWeight.w600,
                  color: accent,
                ),
              ),
            ],
          ),
          SizedBox(height: 12 * s),
          Divider(height: 1, color: _atm.textDim.withOpacity(0.12)),
          SizedBox(height: 10 * s),
          Expanded(
            child: headings.isEmpty
                ? Center(
                    child: Text(
                      'Добавьте # или ##\nв текст листа для\nоглавления',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13.0 * s,
                        height: 1.45,
                        color: _atm.textDim.withOpacity(0.7),
                      ),
                    ),
                  )
                : ListView.separated(
                    itemCount: headings.length,
                    separatorBuilder: (_, __) => SizedBox(height: 4 * s),
                    itemBuilder: (_, idx) {
                      final h = headings[idx];
                      return InkWell(
                        borderRadius: BorderRadius.circular(9),
                        onTap: () {
                          if (_readerScrollCtrl.hasClients) {
                            final max =
                                _readerScrollCtrl.position.maxScrollExtent;
                            _readerScrollCtrl.animateTo(
                              (max * h.ratio).clamp(0.0, max),
                              duration: const Duration(milliseconds: 240),
                              curve: Curves.easeOutCubic,
                            );
                          }
                        },
                        child: Padding(
                          padding: EdgeInsets.fromLTRB(
                            (h.level == 2 ? 18 : 6) * s,
                            6 * s,
                            6 * s,
                            6 * s,
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: (h.level == 1 ? 6.5 : 4.5) * s,
                                height: (h.level == 1 ? 6.5 : 4.5) * s,
                                decoration: BoxDecoration(
                                  color: accent
                                      .withOpacity(h.level == 1 ? 0.9 : 0.5),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              SizedBox(width: 8 * s),
                              Expanded(
                                child: Text(
                                  h.text,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: (h.level == 1 ? 14.0 : 12.8) * s,
                                    fontWeight: h.level == 1
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                    color: h.level == 1
                                        ? _atm.textMain
                                        : _atm.textDim,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }





  Widget _buildLeftStem() {
    final s = (_activeNote == null ? _gardenScale : _fontScale).clamp(0.85, 1.45);
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: TextScaler.linear(s),
      ),
      child: Container(
        width: 278 * s,
        margin: const EdgeInsets.fromLTRB(12, 23, 0, 28),
        padding: const EdgeInsets.fromLTRB(16, 15, 14, 13),
        decoration: BoxDecoration(
          color: _atm.surface.withOpacity(0.92),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _atm.leafTint.withOpacity(0.14),
            width: 1.0,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  if (_isEditing) _saveActiveNote();
                  setState(() {
                    _activeNote = null;
                    _tagShuffleSeed = DateTime.now().millisecondsSinceEpoch;
                    _isEditing = false;
                    _isZenMode = false;
                    _selectedCategory = 'Все';
                    _selectedTag = null;
                  });
                  playSound('audio-volume-change');
                },
                child: Row(
                  children: [
                    Container(
                      width: 34 * s,
                      height: 34 * s,
                      decoration: BoxDecoration(
                        color: _atm.leafTint.withOpacity(0.16),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(14),
                          bottomRight: Radius.circular(14),
                          topRight: Radius.circular(5),
                          bottomLeft: Radius.circular(5),
                        ),
                      ),
                      child: Icon(Icons.eco_rounded,
                          color: _atm.leafTint, size: 19 * s),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'NanLeaf',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.3,
                        color: _atm.textMain,
                      ),
                    ),
                  ],
                ),
              ),
            ),


          const SizedBox(height: 18),
          GestureDetector(
            onTap: _requestCreateNewNote,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 14),
              decoration: BoxDecoration(
                color: _atm.leafTint.withOpacity(0.16),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(18),
                  bottomRight: Radius.circular(18),
                  topRight: Radius.circular(6),
                  bottomLeft: Radius.circular(6),
                ),
                border: Border.all(
                  color: _atm.leafTint.withOpacity(0.38),
                  width: 1.0,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_rounded, size: 19, color: _atm.leafTint),
                  const SizedBox(width: 7),
                  Text(
                    'Новый лист',
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w500,
                      color: _atm.textMain,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Row(
              children: [
                Text(
                  'ГЕРБАРИЙ',
                  style: TextStyle(
                    fontSize: 11,
                    letterSpacing: 1.1,
                    fontWeight: FontWeight.w500,
                    color: _atm.textDim.withOpacity(0.85),
                  ),
                ),
                const Spacer(),
                InkWell(
                  onTap: _showAddCategoryDialog,
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: EdgeInsets.all(4),
                    child: Icon(Icons.add_circle_outline_rounded,
                        size: 17, color: _atm.textDim),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.separated(
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(height: 4),
              itemBuilder: (_, idx) {
                final cat = _categories[idx];
                final selected = _selectedCategory == cat && _activeNote == null;
                final color = LeafTheme.colorForCategory(cat, _categories);
                final canDelete = cat != 'Все';
                
                final count = cat == 'Все'
                    ? _notes.length
                    : _notes.where((n) => n.category == cat).length;

                return GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    if (_isEditing && _activeNote != null) _saveActiveNote();
                    setState(() {
                      _selectedCategory = cat;
                      _selectedTag = null;
                      _activeNote = null;
                      _tagShuffleSeed = DateTime.now().millisecondsSinceEpoch;
                      _isEditing = false;
                      _isZenMode = false;
                    });
                    playSound('audio-volume-change');
                  },
                  onSecondaryTap:
                      canDelete ? () => _deleteCategory(cat) : null,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 160),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 11, vertical: 9),
                    decoration: BoxDecoration(
                      color: selected
                          ? color.withOpacity(0.14)
                          : Colors.transparent,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(14),
                        bottomRight: Radius.circular(14),
                        topRight: Radius.circular(5),
                        bottomLeft: Radius.circular(5),
                      ),
                      border: Border.all(
                        color: selected
                            ? color.withOpacity(0.35)
                            : Colors.transparent,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.9),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(6),
                              bottomRight: Radius.circular(6),
                              topRight: Radius.circular(2),
                              bottomLeft: Radius.circular(2),
                            ),
                          ),
                        ),
                        const SizedBox(width: 9),
                        Expanded(
                          child: Text(
                            cat,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight:
                                  selected ? FontWeight.w500 : FontWeight.w400,
                              color: selected
                                  ? color
                                  : _atm.textMain.withOpacity(0.84),
                            ),
                          ),
                        ),
                        if (selected && canDelete)
                          GestureDetector(
                            onTap: () => _deleteCategory(cat),
                            child: Icon(Icons.close_rounded,
                                size: 15, color: color),
                          )
                        else
                          Text(
                            '$count',
                            style: TextStyle(
                              fontSize: 12,
                              color: _atm.textDim.withOpacity(0.8),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),


          if (_pinnedNotes.isNotEmpty) ...[
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 6),
              child: Row(
                children: [
                  Icon(Icons.push_pin_rounded,
                      size: 13, color: _atm.leafTint),
                  const SizedBox(width: 6),
                  Text(
                    'ЗАКРЕПЛЁННЫЕ (${_pinnedNotes.length})',
                    style: TextStyle(
                      fontSize: 11,
                      letterSpacing: 1.0,
                      fontWeight: FontWeight.w600,
                      color: _atm.textDim.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 84),
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: _pinnedNotes.length,
                separatorBuilder: (_, __) => const SizedBox(height: 3),
                itemBuilder: (_, idx) {
                  final pinned = _pinnedNotes[idx];
                  final isCurrent = _activeNote?.id == pinned.id;
                  final accent = LeafTheme.colorForCategory(
                      pinned.category, _categories);

                  return GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _openNote(pinned, edit: false),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 150),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 7),
                      decoration: BoxDecoration(
                        color: isCurrent
                            ? accent.withOpacity(0.16)
                            : _atm.surfaceHigh.withOpacity(0.75),
                        borderRadius: BorderRadius.circular(11),
                        border: Border.all(
                          color: isCurrent
                              ? accent.withOpacity(0.4)
                              : Colors.transparent,
                        ),
                      ),
                      child: Row(
                        children: [
                          _buildNoteIconWidget(
                            pinned.emoji,
                            size: 14,
                            color: accent,
                          ),
                          const SizedBox(width: 7),
                          Expanded(
                            child: Text(
                              pinned.title.isEmpty
                                  ? 'Без названия'
                                  : pinned.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: isCurrent
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                                color: isCurrent ? accent : _atm.textMain,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],

                   const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
            decoration: BoxDecoration(
              color: _atm.surfaceHigh,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _atm.hairline.withOpacity(0.05)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  _atm.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    color: _atm.textDim,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(LeafTheme.atmospheres.length, (i) {
                    final item = LeafTheme.atmospheres[i];
                    final selected = _atmosphereIndex == i;
                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        setState(() => _atmosphereIndex = i);
                        playSound('audio-volume-change');
                        _saveData();
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 160),
                        width: selected ? 20 : 16,
                        height: selected ? 20 : 16,
                        decoration: BoxDecoration(
                          color:
                              item.leafTint.withOpacity(selected ? 0.95 : 0.6),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: selected
                                ? (_atm.isLight
                                    ? Colors.black54
                                    : _atm.hairline.withOpacity(0.85))
                                : Colors.black12,
                            width: 1.5,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),
          GestureDetector(
            onTap: _showBackupDialog,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
              decoration: BoxDecoration(
                color: _atm.surfaceHigh,
                borderRadius: BorderRadius.circular(13),
                border: Border.all(
                  color: _atm.hairline.withOpacity(0.05),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.sync_alt_rounded,
                      size: 16, color: _atm.textDim),
                  const SizedBox(width: 8),
                  Text(
                    'Бэкапы и импорт',
                    style: TextStyle(
                      fontSize: 13.5,
                      color: _atm.textDim,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}


  Widget _buildFloatingSearchBar() {
    final tags = _allTags;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          decoration: BoxDecoration(
            color: _atm.surface.withOpacity(0.95),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: _atm.leafTint.withOpacity(0.18),
              width: 1.0,
            ),
          ),
          child: Row(
            children: [
              Icon(
                Icons.search_rounded,
                size: 20,
                color: _atm.leafTint.withOpacity(0.85),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _searchCtrl,
                  focusNode: _mainSearchFocusNode,
                  onChanged: (val) => setState(() {
                    _searchQuery = val;
                    _gardenSelectedIndex = -1;
                  }),
                  style: TextStyle(
                    fontSize: 15,
                    color: _atm.textMain,
                  ),

                  decoration: InputDecoration(
                    hintText:
                        'Поиск по заголовку, тексту, коду или #тегу...',
                    hintStyle: TextStyle(
                      fontSize: 14,
                      color: _atm.textDim.withOpacity(0.85),
                    ),
                    border: InputBorder.none,
                    isDense: true,
                  ),
                ),
              ),
              if (_searchQuery.isNotEmpty || _selectedTag != null) ...[
                IconButton(
                  tooltip: 'Сбросить поиск и теги',
                  constraints: const BoxConstraints(),
                  padding: const EdgeInsets.all(4),
                  icon: Icon(Icons.close_rounded,
                      size: 18, color: _atm.textDim),
                  onPressed: () {
                    _searchCtrl.clear();
                    setState(() {
                      _searchQuery = '';
                      _selectedTag = null;
                    });
                  },
                ),
                const SizedBox(width: 6),
              ],
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: _atm.leafTint.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: _atm.leafTint.withOpacity(0.16),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'Уменьшить карточки (до 100%)',
                      constraints: const BoxConstraints(),
                      padding: const EdgeInsets.all(3),
                      icon: Icon(
                        Icons.remove_rounded,
                        size: 15,
                        color: _gardenScale <= 1.0
                            ? _atm.textDim.withOpacity(0.35)
                            : _atm.textMain.withOpacity(0.85),
                      ),
                      onPressed: _gardenScale <= 1.0
                          ? null
                          : () => _changeGardenScale(-0.10),
                    ),
                    Tooltip(
                      message: 'Сбросить масштаб карточек (100%)',
                      child: InkWell(
                        borderRadius: BorderRadius.circular(6),
                        onTap: () => _changeGardenScale(1.0 - _gardenScale),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          child: Text(
                            '${(_gardenScale * 100).round()}%',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: _atm.leafTint,
                            ),
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Увеличить карточки и шрифт (до 150%)',
                      constraints: const BoxConstraints(),
                      padding: const EdgeInsets.all(3),
                      icon: Icon(
                        Icons.add_rounded,
                        size: 15,
                        color: _gardenScale >= 1.50
                            ? _atm.textDim.withOpacity(0.35)
                            : _atm.textMain.withOpacity(0.85),
                      ),
                      onPressed: _gardenScale >= 1.50
                          ? null
                          : () => _changeGardenScale(0.10),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),

        if (tags.isNotEmpty) ...[
          const SizedBox(height: 10),
          SizedBox(
            height: 30,
            child: Listener(
              onPointerSignal: (event) {
                if (event is PointerScrollEvent && _tagScrollCtrl.hasClients) {
                  final nextOffset = (_tagScrollCtrl.offset +
                          event.scrollDelta.dy +
                          event.scrollDelta.dx)
                      .clamp(0.0, _tagScrollCtrl.position.maxScrollExtent);
                  _tagScrollCtrl.jumpTo(nextOffset);
                }
              },
              child: ScrollConfiguration(
                behavior: ScrollConfiguration.of(context).copyWith(
                  dragDevices: {
                    PointerDeviceKind.touch,
                    PointerDeviceKind.mouse,
                  },
                ),
                child: ListView.separated(
                  controller: _tagScrollCtrl,
                  scrollDirection: Axis.horizontal,
                  itemCount: tags.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 6),
                  itemBuilder: (_, idx) {
                    final tag = tags[idx];
                    final active = _selectedTag == tag;
                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => _selectTagFilter(tag),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 150),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 11, vertical: 5),
                        decoration: BoxDecoration(
                          color: active
                              ? _atm.leafTint.withOpacity(0.22)
                              : _atm.surface.withOpacity(0.85),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: active
                                ? _atm.leafTint.withOpacity(0.55)
                                : _atm.hairline.withOpacity(0.06),
                          ),
                        ),
                        child: Text(
                          tag,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight:
                                active ? FontWeight.w600 : FontWeight.w400,
                            color: active ? _atm.leafTint : _atm.textDim,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }




  Widget _buildGardenGrid() {
    final notes = _visibleNotes;
    final s = _gardenScale;

    if (notes.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🌱', style: TextStyle(fontSize: 42)),
            const SizedBox(height: 12),
            Text(
              _selectedTag != null
                  ? 'Листья с тегом $_selectedTag не найдены'
                  : (_searchQuery.isNotEmpty
                      ? 'По запросу «$_searchQuery» листья не найдены'
                      : 'В этом разделе пока нет записей'),
              style: TextStyle(
                fontSize: 15.5,
                color: _atm.textDim,
              ),
            ),
          ],
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final spacing = 16.0 * s;
        final fullWidth = constraints.maxWidth;
        final cols = (fullWidth / (305.0 * s)).floor().clamp(1, 4);
        final cardWidth = (fullWidth - spacing * (cols - 1)) / cols;

        return SingleChildScrollView(
          controller: _gardenScrollCtrl,
          padding: const EdgeInsets.only(bottom: 24),
          child: Wrap(
            spacing: spacing,
            runSpacing: spacing,
            children: List.generate(notes.length, (idx) {
              final note = notes[idx];
              final cardKey =
                  _gardenCardKeys.putIfAbsent(note.id, () => GlobalKey());
              final isCardSelected = idx == _gardenSelectedIndex;
              final accent =
                  LeafTheme.colorForCategory(note.category, _categories);
              final noteTags = note.tags.take(3).toList();
              final titleText =
                  note.title.isEmpty ? 'Без названия' : note.title;
              final isLongTitle = titleText.length > 32;

              return MouseRegion(
                key: cardKey,
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => _openNote(note, edit: false),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    width: cardWidth,
                    height: 206.0 * s,
                    padding: EdgeInsets.fromLTRB(
                      18.0 * s,
                      16.0 * s,
                      14.0 * s,
                      16.0 * s,
                    ),

                    decoration: BoxDecoration(
                      color: _atm.surface,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(26.0 * s),
                        bottomRight: Radius.circular(26.0 * s),
                        topRight: Radius.circular(8.0 * s),
                        bottomLeft: Radius.circular(8.0 * s),
                      ),
                      border: Border.all(
                        color: isCardSelected
                            ? accent
                            : (note.isPinned
                                ? accent.withOpacity(0.50)
                                : accent.withOpacity(0.24)),
                        width: isCardSelected
                            ? 2.0
                            : (note.isPinned ? 1.35 : 1.0),
                      ),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            _buildNoteIconWidget(
                              note.emoji,
                              size: 18.0 * s,
                              color: accent,
                            ),
                            SizedBox(width: 8.0 * s),
                            Expanded(
                              child: Text(
                                note.category,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12.5 * s,
                                  fontWeight: FontWeight.w500,
                                  color: accent.withOpacity(0.9),
                                ),
                              ),
                            ),

                            if (note.hasCode)
                              Container(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 7.0 * s, vertical: 2.0 * s),
                                decoration: BoxDecoration(
                                  color: accent.withOpacity(0.14),
                                  borderRadius: BorderRadius.circular(7.0 * s),
                                ),
                                child: Text(
                                  '</>',
                                  style: TextStyle(
                                    fontSize: 11.0 * s,
                                    fontWeight: FontWeight.w600,
                                    color: accent,
                                  ),
                                ),
                              ),
                            SizedBox(width: 4.0 * s),
                            IconButton(
                              tooltip: note.isPinned
                                  ? 'Открепить лист'
                                  : 'Закрепить лист',
                              constraints: const BoxConstraints(),
                              padding: const EdgeInsets.all(4),
                              icon: Icon(
                                note.isPinned
                                    ? Icons.push_pin_rounded
                                    : Icons.push_pin_outlined,
                                size: 15.0 * s,
                                color: note.isPinned
                                    ? accent
                                    : _atm.textDim.withOpacity(0.55),
                              ),
                              onPressed: () => _togglePinNote(note),
                            ),
                            const SizedBox(width: 2),
                            IconButton(
                              tooltip: 'Удалить лист',
                              constraints: const BoxConstraints(),
                              padding: const EdgeInsets.all(4),
                              icon: Icon(
                                Icons.close_rounded,
                                size: 16.0 * s,
                                color: _atm.textDim.withOpacity(0.55),
                              ),
                              onPressed: () => _deleteNote(note),
                            ),
                          ],
                        ),
                        SizedBox(height: 10.0 * s),
                        Text(
                          titleText,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16.0 * s,
                            height: 1.28,
                            fontWeight: FontWeight.w600,
                            letterSpacing: -0.1,
                            color: _atm.textMain.withOpacity(0.90),
                          ),
                        ),
                        SizedBox(height: 7.0 * s),
                        Expanded(
                          child: Text(
                            note.plainPreview,
                            maxLines: isLongTitle
                                ? (noteTags.isEmpty ? 3 : 2)
                                : (noteTags.isEmpty ? 4 : 3),
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13.8 * s,
                              height: 1.45,
                              color: _atm.textMain.withOpacity(0.68),
                            ),
                          ),
                        ),
                        if (noteTags.isNotEmpty) ...[
                          SizedBox(height: 6.0 * s),
                          Wrap(
                            spacing: 8.0 * s,
                            children: noteTags
                                .map((t) => GestureDetector(
                                      onTap: () => _selectTagFilter(t),
                                      child: Text(
                                        t,
                                        style: TextStyle(
                                          fontSize: 12.0 * s,
                                          color: accent.withOpacity(0.85),
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ))
                                .toList(),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        );
      },
    );
  }






  Widget _buildBlockEditor(Color accent) {
    final fullText = _bodyCtrl.text;
    final regex = RegExp(
      r':::sketch\s*\n([\s\S]*?)\n:::|:::table\s*\n([\s\S]*?)\n:::|!\[([^\]]*)\]\(([^)]+)\)',
      multiLine: true,
    );

    final matches = regex.allMatches(fullText).toList();

    if (matches.isEmpty) {
      _chunkCtrls.clear();
      _syncChunksToBody = () {};
      return TextField(
        controller: _bodyCtrl,
        maxLines: null,
        expands: true,
        textAlignVertical: TextAlignVertical.top,
        onChanged: (_) => setState(() {}),
        style: TextStyle(
          fontSize: 15.5,
          height: 1.55,
          color: _atm.textMain,
        ),
        decoration: InputDecoration(
          hintText:
              'Пишите заметку здесь... Добавляйте #теги, заголовки # / ## или блоки кода ```язык ... ```',
          hintStyle: TextStyle(color: _atm.textDim),
          border: InputBorder.none,
        ),
      );
    }

    final chunks = <String>[];
    final mediaMatches = <RegExpMatch>[];
    int lastEnd = 0;

    for (final m in matches) {
      chunks.add(fullText.substring(lastEnd, m.start));
      mediaMatches.add(m);
      lastEnd = m.end;
    }
    chunks.add(fullText.substring(lastEnd));

    while (_chunkCtrls.length < chunks.length) {
      _chunkCtrls.add(
        _SvgRichTextController(
          iconColor: accent,
          svgPaths: _customSvgIcons,
        ),
      );
    }
    while (_chunkCtrls.length > chunks.length) {
      _chunkCtrls.removeLast().dispose();
    }


    void syncChunksToBody() {
      final sb = StringBuffer();
      for (int i = 0; i < _chunkCtrls.length; i++) {
        sb.write(_chunkCtrls[i].text);
        if (i < mediaMatches.length) {
          sb.write(mediaMatches[i].group(0));
        }
      }
      _bodyCtrl.text = sb.toString();
    }

    _syncChunksToBody = syncChunksToBody;

    final children = <Widget>[];
    for (int i = 0; i < chunks.length; i++) {
      final chunkIdx = i;
      final chunkCtrl = _chunkCtrls[chunkIdx];
      if (chunkCtrl.text != chunks[chunkIdx]) {
        chunkCtrl.text = chunks[chunkIdx];
      }


      children.add(
        TextField(
          key: ValueKey('block_txt_${chunkIdx}_${mediaMatches.length}'),
          controller: chunkCtrl,
          maxLines: null,
          onTap: () => _activeChunkIdx = chunkIdx,
          style: TextStyle(
            fontSize: 15.5,
            height: 1.55,
            color: _atm.textMain,
          ),
          decoration: InputDecoration(
            hintText: chunkIdx == 0
                ? 'Текст перед блоком...'
                : 'Продолжить текст...',
            hintStyle: TextStyle(color: _atm.textDim.withOpacity(0.6)),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 8),
          ),
          onChanged: (_) {
            _activeChunkIdx = chunkIdx;
            syncChunksToBody();
          },
        ),
      );

      if (i < mediaMatches.length) {
        final m = mediaMatches[i];
        final mStart = m.start;
        final mEnd = m.end;

        if (m.group(4) != null) {
          final imgAlt = (m.group(3) ?? '').trim();
          final imgPath = (m.group(4) ?? '').trim();
          final imgFile = File(imgPath);
          final isSvg = imgPath.toLowerCase().endsWith('.svg');

          children.add(
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Stack(
                  children: [
                    MouseRegion(
                      cursor: SystemMouseCursors.click,
                      child: GestureDetector(
                        onTap: () => _showFullImagePreview(imgPath, imgAlt),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(14),
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(
                              maxHeight: 420,
                              maxWidth: 760,
                            ),
                            child: imgFile.existsSync()
                                ? (isSvg
                                    ? SvgPicture.file(imgFile,
                                        fit: BoxFit.scaleDown)
                                    : Image.file(imgFile,
                                        fit: BoxFit.scaleDown))
                                : Container(
                                    padding: const EdgeInsets.all(14),
                                    color: _atm.codeBg,
                                    child: Text('Файл не найден: $imgPath',
                                        style: TextStyle(color: _atm.textDim)),
                                  ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 6,
                      right: 6,
                      child: Material(
                        color: _atm.surface.withOpacity(0.85),
                        borderRadius: BorderRadius.circular(10),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(10),
                          onTap: () {
                            syncChunksToBody();
                            setState(() {
                              _bodyCtrl.text = _bodyCtrl.text
                                  .replaceRange(mStart, mEnd, '')
                                  .replaceAll('\n\n\n', '\n\n');
                            });
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(6),
                            child: Icon(Icons.close_rounded,
                                size: 16, color: _atm.textMain),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        } else if (m.group(2) != null) {

          final rawTable = m.group(2) ?? '';
          final rows = rawTable
              .split('\n')
              .where((line) => line.trim().isNotEmpty)
              .map((line) => line.split('|').map((c) => c.trim()).toList())
              .toList();
          if (rows.isEmpty) {
            rows.add(['Заголовок 1', 'Заголовок 2']);
            rows.add(['', '']);
          }
          final colCount = rows.fold<int>(
              1, (maxC, r) => r.length > maxC ? r.length : maxC);
          for (final r in rows) {
            while (r.length < colCount) {
              r.add('');
            }
          }

          void updateTableBlock(List<List<String>> updatedRows) {
            final serialized = updatedRows
                .map((r) =>
                    r.map((c) => c.replaceAll('|', '/').trim()).join(' | '))
                .join('\n');
            final replacement = ':::table\n$serialized\n:::';
            final full = StringBuffer();
            for (int k = 0; k < _chunkCtrls.length; k++) {
              full.write(_chunkCtrls[k].text);
              if (k < mediaMatches.length) {
                full.write(k == i ? replacement : mediaMatches[k].group(0));
              }
            }
            setState(() {
              _bodyCtrl.text = full.toString();
            });
          }

          children.add(
            _buildInlineTableEditor(
              key: ValueKey('table_editor_${i}_${rows.length}_$colCount'),
              rows: rows,
              colCount: colCount,
              accent: accent,
              onChanged: updateTableBlock,
              onDeleteTable: () {
                syncChunksToBody();
                setState(() {
                  _bodyCtrl.text = _bodyCtrl.text
                      .replaceRange(mStart, mEnd, '')
                      .replaceAll('\n\n\n', '\n\n');
                });
              },
            ),
          );


        } else {
          final sketch = SketchData.decode(m.group(1) ?? '');
          children.add(
            Container(
              margin: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: _atm.codeBg,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: accent.withOpacity(0.32)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(14, 8, 10, 4),
                    child: Row(
                      children: [
                        Icon(Icons.draw_rounded, size: 15, color: accent),
                        const SizedBox(width: 6),
                        Text(
                          'СКЕТЧ В ЗАМЕТКЕ',
                          style: TextStyle(
                            fontSize: 11,
                            letterSpacing: 1.0,
                            fontWeight: FontWeight.w600,
                            color: accent,
                          ),
                        ),
                        const Spacer(),
                        TextButton.icon(
                          style: TextButton.styleFrom(
                            foregroundColor: _atm.textMain,
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                          ),
                          onPressed: () {
                            syncChunksToBody();
                            _openSketchBoardDialog(
                              initialSketch: sketch,
                              replaceStart: mStart,
                              replaceEnd: mEnd,
                            );
                          },
                          icon: const Icon(Icons.edit_outlined, size: 15),
                          label: const Text('Дорисовать',
                              style: TextStyle(fontSize: 12.5)),
                        ),
                        IconButton(
                          tooltip: 'Удалить скетч',
                          constraints: const BoxConstraints(),
                          padding: const EdgeInsets.all(6),
                          icon: Icon(Icons.delete_outline_rounded,
                              size: 17, color: _atm.textDim),
                          onPressed: () {
                            syncChunksToBody();
                            setState(() {
                              _bodyCtrl.text = _bodyCtrl.text
                                  .replaceRange(mStart, mEnd, '')
                                  .replaceAll('\n\n\n', '\n\n');
                            });
                          },
                        ),
                      ],
                    ),
                  ),
        
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(18)),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxHeight: 310),
                      child: AspectRatio(
                        aspectRatio: 840 / 540,
                        child: FittedBox(
                          fit: BoxFit.contain,
                          alignment: Alignment.center,
                          child: SizedBox(
                            width: 840,
                            height: 540,
                            child: CustomPaint(
                              painter: SketchBoardPainter(
                                strokes: sketch.strokes,
                                atm: _atm,
                                showGrid: true,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }
      }
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.only(bottom: 72),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ...children,
          const SizedBox(height: 36),
        ],
      ),
    );
  }
  
  
    Widget _buildInlineTableEditor({
    required Key key,
    required List<List<String>> rows,
    required int colCount,
    required Color accent,
    required void Function(List<List<String>> updatedRows) onChanged,
    required VoidCallback onDeleteTable,
  }) {
    String extractStatus(String cell) {
      if (cell.startsWith('[ok]')) return '[ok]';
      if (cell.startsWith('[no]')) return '[no]';
      if (cell.startsWith('[warn]')) return '[warn]';
      return '';
    }

    String extractText(String cell) {
      final st = extractStatus(cell);
      if (st.isEmpty) return cell;
      return cell.substring(st.length).trimLeft();
    }

    String nextStatus(String current) {
      switch (current) {
        case '':
          return '[ok]';
        case '[ok]':
          return '[no]';
        case '[no]':
          return '[warn]';
        default:
          return '';
      }
    }

    Widget statusIcon(String st) {
      switch (st) {
        case '[ok]':
          return const Icon(Icons.check_circle_rounded,
              size: 16, color: Color(0xFF4CAF7D));
        case '[no]':
          return const Icon(Icons.cancel_rounded,
              size: 16, color: Color(0xFFE06C75));
        case '[warn]':
          return const Icon(Icons.warning_amber_rounded,
              size: 16, color: Color(0xFFE5C07B));
        default:
          return Icon(Icons.radio_button_unchecked_rounded,
              size: 15, color: _atm.textDim.withOpacity(0.45));
      }
    }

    return Container(
      key: key,
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
      decoration: BoxDecoration(
        color: _atm.codeBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withOpacity(0.32)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(Icons.table_chart_outlined, size: 15, color: accent),
              const SizedBox(width: 6),
              Text(
                'ТАБЛИЦА (${rows.length}×$colCount/5)',
                style: TextStyle(
                  fontSize: 11,
                  letterSpacing: 1.0,
                  fontWeight: FontWeight.w600,
                  color: accent,
                ),
              ),
              const Spacer(),
              TextButton.icon(
                style: TextButton.styleFrom(
                  foregroundColor: _atm.textMain,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
                onPressed: () {
                  final copy = rows.map((r) => List<String>.from(r)).toList();
                  copy.add(List.filled(colCount, ''));
                  onChanged(copy);
                },
                icon: const Icon(Icons.add_rounded, size: 15),
                label: const Text('Строка', style: TextStyle(fontSize: 12)),
              ),
              TextButton.icon(
                style: TextButton.styleFrom(
                  foregroundColor:
                      colCount < 5 ? _atm.textMain : _atm.textDim.withOpacity(0.4),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
                onPressed: colCount >= 5
                    ? null
                    : () {
                        final copy =
                            rows.map((r) => List<String>.from(r)).toList();
                        for (int r = 0; r < copy.length; r++) {
                          copy[r].add(r == 0 ? 'Столбец ${colCount + 1}' : '');
                        }
                        onChanged(copy);
                      },
                icon: const Icon(Icons.view_column_outlined, size: 15),
                label: Text(
                  colCount >= 5 ? 'Макс. 5' : 'Столбец',
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              IconButton(
                tooltip: 'Удалить таблицу',
                constraints: const BoxConstraints(),
                padding: const EdgeInsets.all(6),
                icon: Icon(Icons.delete_outline_rounded,
                    size: 17, color: _atm.textDim),
                onPressed: onDeleteTable,
              ),
            ],
          ),
          const SizedBox(height: 6),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Table(
              border: TableBorder.all(
                color: _atm.hairline.withOpacity(0.14),
                width: 1,
              ),
              columnWidths: {
                for (int c = 0; c < colCount; c++) c: const FlexColumnWidth(),
                colCount: const FixedColumnWidth(30),
              },
              children: [
                for (int r = 0; r < rows.length; r++)
                  TableRow(
                    decoration: BoxDecoration(
                      color: r == 0
                          ? accent.withOpacity(0.10)
                          : (r.isEven
                              ? _atm.surface.withOpacity(0.45)
                              : Colors.transparent),
                    ),
                    children: [
                      for (int c = 0; c < colCount; c++)
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          child: Row(
                            children: [
                              Tooltip(
                                message: 'Статус: ✅ / ❌ / ⚠️',
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(6),
                                  onTap: () {
                                    final copy = rows
                                        .map((row) => List<String>.from(row))
                                        .toList();
                                    final curSt = extractStatus(copy[r][c]);
                                    final curTxt = extractText(copy[r][c]);
                                    final nxt = nextStatus(curSt);
                                    copy[r][c] = nxt.isEmpty
                                        ? curTxt
                                        : (curTxt.isEmpty
                                            ? nxt
                                            : '$nxt $curTxt');
                                    onChanged(copy);
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.all(4),
                                    child: statusIcon(extractStatus(rows[r][c])),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: TextFormField(
                                  initialValue: extractText(rows[r][c]),
                                  maxLines: null,
                                  style: TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: r == 0
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                    color: _atm.textMain,
                                  ),
                                  decoration: InputDecoration(
                                    isDense: true,
                                    hintText: r == 0 ? 'Заголовок...' : 'Текст...',
                                    hintStyle: TextStyle(
                                      fontSize: 12.5,
                                      color: _atm.textDim.withOpacity(0.55),
                                    ),
                                    border: InputBorder.none,
                                    contentPadding:
                                        const EdgeInsets.symmetric(vertical: 6),
                                  ),
                                  onChanged: (val) {
                                    final curSt = extractStatus(rows[r][c]);
                                    final cleanVal = val.replaceAll('|', '/');
                                    rows[r][c] = curSt.isEmpty
                                        ? cleanVal
                                        : (cleanVal.isEmpty
                                            ? curSt
                                            : '$curSt $cleanVal');
                                    final serialized = rows
                                        .map((row) => row
                                            .map((cell) => cell.trim())
                                            .join(' | '))
                                        .join('\n');
                                    final replacement =
                                        ':::table\n$serialized\n:::';
                                    final full = StringBuffer();
                                    final allM = RegExp(
                                      r':::sketch\s*\n([\s\S]*?)\n:::|:::table\s*\n([\s\S]*?)\n:::|!\[([^\]]*)\]\(([^)]+)\)',
                                      multiLine: true,
                                    ).allMatches(_bodyCtrl.text).toList();
                                    final sb = StringBuffer();
                                    for (int k = 0;
                                        k < _chunkCtrls.length;
                                        k++) {
                                      sb.write(_chunkCtrls[k].text);
                                      if (k < allM.length) {
                                        final grp = allM[k].group(0)!;
                                        sb.write(grp.startsWith(':::table')
                                            ? replacement
                                            : grp);
                                      }
                                    }
                                    _bodyCtrl.text = sb.toString();
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),
                      Center(
                        child: rows.length <= 1
                            ? const SizedBox.shrink()
                            : InkWell(
                                borderRadius: BorderRadius.circular(6),
                                onTap: () {
                                  final copy = rows
                                      .map((row) => List<String>.from(row))
                                      .toList();
                                  copy.removeAt(r);
                                  onChanged(copy);
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(4),
                                  child: Icon(Icons.close_rounded,
                                      size: 14, color: _atm.textDim),
                                ),
                              ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          if (colCount > 1)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Row(
                children: [
                  for (int c = 0; c < colCount; c++)
                    Expanded(
                      child: Center(
                        child: InkWell(
                          borderRadius: BorderRadius.circular(6),
                          onTap: () {
                            final copy = rows
                                .map((row) => List<String>.from(row))
                                .toList();
                            for (final row in copy) {
                              if (c < row.length) row.removeAt(c);
                            }
                            onChanged(copy);
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            child: Text(
                              '× стлб ${c + 1}',
                              style: TextStyle(
                                  fontSize: 10.5,
                                  color: _atm.textDim.withOpacity(0.75)),
                            ),
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(width: 30),
                ],
              ),
            ),
        ],
      ),
    );
  }

  
  
  
  
  

  Widget _buildLeafReaderAndEditor() {
    final note = _activeNote!;
    final accent = LeafTheme.colorForCategory(note.category, _categories);
    final segments = parseContentSegments(note.body);
    final availableCats = _categories.where((c) => c != 'Все').toList();
    const quickEmojis = [
      // 1. Природа и атмосфера
      '🍃', '🌿', '🌱', '🍀', '🌲', '🌳', '🌴', '🌵',
      '🌸', '🌺', '🌻', '🌷', '🍁', '🍂', '🌾', '🪴',
      '❄️', '🌊', '💧', '🔥', '⚡', '☀️', '🌙', '⭐',
      '✨', '🌟', '🌈', '☁️', '⛰️', '🌋', '🪐', '🌍',

      // 2. Код, IT, разработка, железо и сети
      '🧑‍💻', '💻', '🖥️', '⌨️', '🖱️', '📟', '🧮', '💾',
      '💿', '📱', '🔌', '🔋', '📡', '🛰️', '🌐', '🔗',
      '🔀', '🔁', '🐛', '🏗️', '🧱', '⚙️', '🛠️', '🔧',
      '🔨', '🪛', '🔩', '🧲', '🧪', '🔬', '🧬', '🤖',
      '👾', '🕹️', '🛡️', '🔒', '🔓', '🔑', '🗝️', '📶',

      // 3. Офис, документы, аналитика и задачи
      '📌', '📍', '📎', '🖇️', '📁', '📂', '🗂️', '📋',
      '📄', '📃', '📑', '📊', '📈', '📉', '📅', '📆',
      '⏰', '⏳', '⌛', '🔍', '🔎', '💡', '🧠', '🎯',
      '✅', '☑️', '❌', '⚠️', '❗', '❓', '💬', '💭',

      // 4. Учёба, фокус и акценты
      '📚', '📖', '📓', '📔', '✏️', '🖊️', '🖋️', '📐',
      '📏', '📦', '🏷️', '🔖', '🚀', '💎', '☕', '🍵',
      '🦊', '🦉', '🐝', '🦋', '🐢', '🐋', '🩷', '🧡',

      // 5. Бизнес, медиа, дизайн и порядок
      '💰', '💳', '🧾', '🏦', '🏢', '🚚', '🗺️', '🧭',
      '📢', '🔔', '🎨', '📷', '🎧', '🎬', '🧩', '♻️'
    ];

    

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: _atm.surface.withOpacity(0.96),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
          topRight: Radius.circular(10),
          bottomLeft: Radius.circular(10),
        ),
        border: Border.all(
          color: accent.withOpacity(0.24),
          width: 1.0,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: 6,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              TextButton.icon(
                style: TextButton.styleFrom(
                  foregroundColor: _atm.textDim,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                ),
                onPressed: () {
                  if (_isEditing) _saveActiveNote();
                  setState(() {
                    _activeNote = null;
                    _tagShuffleSeed = DateTime.now().millisecondsSinceEpoch;
                    _isEditing = false;
                    _isZenMode = false;
                  });
                },
                icon: const Icon(Icons.arrow_back_rounded, size: 18),
                label: const Text('В сад'),
              ),
              if (!_isEditing && _isZenMode)
                Tooltip(
                  message: _isReaderDrawerOpen
                      ? 'Свернуть панель оглавления и разделов'
                      : 'Развернуть оглавление и категории',
                  child: InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () => setState(
                        () => _isReaderDrawerOpen = !_isReaderDrawerOpen),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: _isReaderDrawerOpen
                            ? accent.withOpacity(0.18)
                            : _atm.surfaceHigh,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: _isReaderDrawerOpen
                              ? accent.withOpacity(0.55)
                              : Colors.transparent,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.string(
                            '''<svg xmlns="http://w3.org" viewBox="0 0 20 20" width="16" height="16">
                              <path d="M10 2 C14 5, 15 10, 10 17 C5 10, 6 5, 10 2 Z" fill="none" stroke="#${accent.value.toRadixString(16).substring(2).padLeft(6, '0')}" stroke-width="1.6"/>
                              <line x1="10" y1="5" x2="10" y2="17" stroke="#${accent.value.toRadixString(16).substring(2).padLeft(6, '0')}" stroke-width="1.4"/>
                            </svg>''',
                            width: 15,
                            height: 15,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            _isReaderDrawerOpen ? 'Скрыть панель' : 'Оглавление',
                            style: TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                              color: _atm.textDim,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),


              if (_visibleNotes.length > 1) ...[
                IconButton(
                  tooltip: 'Предыдущий лист (Alt + ←)',
                  constraints: const BoxConstraints(),
                  padding: const EdgeInsets.all(6),
                  onPressed: () => _navigateAdjacentNote(-1),
                  icon: Icon(Icons.chevron_left_rounded,
                      size: 20, color: _atm.textDim),
                ),
                IconButton(
                  tooltip: 'Следующий лист (Alt + →)',
                  constraints: const BoxConstraints(),
                  padding: const EdgeInsets.all(6),
                  onPressed: () => _navigateAdjacentNote(1),
                  icon: Icon(Icons.chevron_right_rounded,
                      size: 20, color: _atm.textDim),
                ),
              ],
              const SizedBox(width: 4),
              Tooltip(
                message: 'Выбрать значок для листа (Alt+M)',
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: () => _showLeafEmojiPicker(note, accent),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: _atm.surfaceHigh,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: _buildNoteIconWidget(
                        note.emoji,
                        size: 18,
                        color: accent,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 10),
              DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: availableCats.contains(note.category)
                      ? note.category
                      : (availableCats.isNotEmpty
                          ? availableCats.first
                          : 'Без категории'),
                  dropdownColor: Color.alphaBlend(
                    _atm.surfaceHigh,
                    _atm.bg.withAlpha(255),
                  ),
                  borderRadius: BorderRadius.circular(14),
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                    color: accent,
                  ),
                  items: (availableCats.isNotEmpty
                          ? availableCats
                          : ['Без категории'])
                      .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                      .toList(),
                  onChanged: (val) {
                    if (val == null) return;
                    setState(() => note.category = val);
                    _saveData();
                  },
                ),
              ),


             
              const SizedBox(width: 8),
              if (_isEditing)
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accent.withOpacity(0.18),
                    foregroundColor: accent,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(color: accent.withOpacity(0.4)),
                    ),
                  ),
                  onPressed: _saveActiveNote,
                  icon: Icon(Icons.check_rounded, size: 18),
                  label: Text('Готово'),
                )
             
              else
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: _atm.textMain,
                    side: BorderSide(color: _atm.hairline.withOpacity(0.12)),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () => setState(() => _isEditing = true),
                  icon: Icon(Icons.edit_outlined, size: 17),
                  label: Text('Редактировать'),
                ),
              const SizedBox(width: 8),
              IconButton(
                tooltip: 'Уменьшить шрифт (Ctrl + -)',
                constraints: const BoxConstraints(),
                padding: const EdgeInsets.all(6),
                onPressed: () => _changeFontScale(-0.08),
                icon: Icon(Icons.text_decrease_rounded,
                    size: 19, color: _atm.textDim),
              ),
              Text(
                '${(_fontScale * 100).round()}%',
                style: TextStyle(fontSize: 12, color: _atm.textDim),
              ),
              IconButton(
                tooltip: 'Увеличить шрифт (Ctrl + =)',
                constraints: const BoxConstraints(),
                padding: const EdgeInsets.all(6),
                onPressed: () => _changeFontScale(0.08),
                icon: Icon(Icons.text_increase_rounded,
                    size: 19, color: _atm.textDim),
              ),                
              const SizedBox(width: 8),
              IconButton(
                tooltip:
                    _isZenMode ? 'Выйти из Zen-режима' : 'Zen-чтение (фокус)',
                onPressed: () {
                  setState(() => _isZenMode = !_isZenMode);
                  playSound('audio-volume-change');
                },
                icon: Icon(
                  _isZenMode
                      ? Icons.fullscreen_exit_rounded
                      : Icons.fullscreen_rounded,
                  size: 21,
                  color: _isZenMode ? accent : _atm.textDim,
                ),
              ),
              IconButton(
                tooltip: 'Удалить лист',
                onPressed: () => _deleteNote(note),
                icon: Icon(Icons.delete_outline_rounded,
                    size: 20, color: _atm.textDim),
              ),
              IconButton(
                tooltip: note.isPinned ? 'Открепить лист' : 'Закрепить лист',
                onPressed: () => _togglePinNote(note),
                icon: Icon(
                  note.isPinned
                      ? Icons.push_pin_rounded
                      : Icons.push_pin_outlined,
                  size: 20,
                  color: note.isPinned ? accent : _atm.textDim,
                ),
              ),
              
            ],
          ),
          const SizedBox(height: 16),

          if (_isEditing) ...[
            TextField(
              controller: _titleCtrl,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: _atm.textMain,
              ),
              decoration: InputDecoration(
                hintText: 'Заголовок листа...',
                hintStyle: TextStyle(color: _atm.textDim),
                border: InputBorder.none,
              ),
            ),
            Divider(color: _atm.hairline.withOpacity(0.06)),
            Expanded(
              child: _buildBlockEditor(accent),
            ),
          
            const SizedBox(height: 10),
            LayoutBuilder(
              builder: (context, constraints) {
                final showLabels = constraints.maxWidth >= 1040;


                Widget toolBtn({
                  required String tip,
                  required IconData icon,
                  required String label,
                  required VoidCallback onTap,
                }) {
                  return Tooltip(
                    message: tip,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(9),
                      onTap: onTap,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: showLabels ? 9 : 7,
                          vertical: 6,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(icon, size: 17.5, color: accent),
                            if (showLabels) ...[
                              const SizedBox(width: 5),
                              Text(
                                label,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                  color: accent,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  );
                }

                Widget textBadgeBtn({
                  required String tip,
                  required String text,
                  required VoidCallback onTap,
                  FontWeight weight = FontWeight.w600,
                }) {
                  return Tooltip(
                    message: tip,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(9),
                      onTap: onTap,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 6),
                        child: Text(
                          text,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: weight,
                            color: accent,
                          ),
                        ),
                      ),
                    ),
                  );
                }

                Widget toolbarItem({
                  required String tip,
                  required String keyHint,
                  required String shortLabel,
                  required Widget normalChild,
                  required VoidCallback onTap,
                }) {
                  return Tooltip(
                    message: '$tip (Alt+$keyHint)',
                    child: InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: onTap,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 140),
                        curve: Curves.easeOut,
                        margin: EdgeInsets.symmetric(
                            horizontal: _isAltToolbarHintVisible ? 2.5 : 1),
                        padding: EdgeInsets.symmetric(
                          horizontal: _isAltToolbarHintVisible ? 8 : 9,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: _isAltToolbarHintVisible
                              ? accent.withOpacity(0.12)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: _isAltToolbarHintVisible
                                ? accent.withOpacity(0.32)
                                : Colors.transparent,
                            width: 1,
                          ),
                        ),
                        child: _isAltToolbarHintVisible
                            ? Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 5, vertical: 1.5),
                                    decoration: BoxDecoration(
                                      color: accent,
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: Text(
                                      keyHint,
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w800,
                                        color: _atm.bg,
                                        height: 1.1,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Text(
                                    shortLabel,
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w500,
                                      color: _atm.textMain,
                                      height: 1.15,
                                    ),
                                  ),
                                ],
                              )
                            : normalChild,
                      ),
                    ),
                  );
                }

                Widget iconOnlyBtn({
                  required String tip,
                  required String keyHint,
                  required String shortLabel,
                  required IconData icon,
                  required VoidCallback onTap,
                }) {
                  return Tooltip(
                    message: '$tip (Alt+$keyHint)',
                    child: InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: onTap,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 9, vertical: 7),
                        child: Icon(icon, size: 21, color: accent),
                      ),
                    ),
                  );
                }

                Widget bigBadgeBtn({
                  required String tip,
                  required String keyHint,
                  required String shortLabel,
                  required String text,
                  FontWeight weight = FontWeight.w600,
                  required VoidCallback onTap,
                }) {
                  return Tooltip(
                    message: '$tip (Alt+$keyHint)',
                    child: InkWell(
                      borderRadius: BorderRadius.circular(10),
                      onTap: onTap,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 9, vertical: 6),
                        child: Text(
                          text,
                          style: TextStyle(
                            fontSize: 15.5,
                            fontWeight: weight,
                            color: accent,
                            height: 1.2,
                          ),
                        ),
                      ),
                    ),
                  );
                }

                Widget divider() {
                  return Container(
                    width: 1,
                    height: 18,
                    margin: const EdgeInsets.symmetric(horizontal: 5),
                    color: accent.withOpacity(0.18),
                  );
                }

                final altShortcuts =
                    <({String key, String label, VoidCallback action})>[
                  (
                    key: '1',
                    label: 'Заголовок H1',
                    action: () => _toggleHeading(level: 1),
                  ),
                  (
                    key: '2',
                    label: 'Подзаголовок H2',
                    action: () => _toggleHeading(level: 2),
                  ),
                  (
                    key: '3',
                    label: 'Список',
                    action: () => _toggleSelectedLinesList(numbered: false)
                  ),
                  (
                    key: '4',
                    label: 'Нумерация',
                    action: () => _toggleSelectedLinesList(numbered: true)
                  ),
                  (
                    key: '5',
                    label: 'Линия',
                    action: () => _insertLineSnippet('\n---\n')
                  ),
                  (
                    key: '6',
                    label: 'Маркер',
                    action: _toggleInlineMarker,
                  ),
                  (
                    key: '7',
                    label: 'Блок',
                    action: _toggleCalloutBlock,
                  ),
                  (key: 'Q', label: 'Тег', action: _toggleInlineTag),
                  (key: 'W', label: 'Ссылка', action: _insertLinkTemplate),
                  (key: 'E', label: 'Код', action: _toggleCodeBlock),
                  (key: 'R', label: 'Картинка', action: _pickAndInsertImage),
                  (key: 'T', label: 'Видео', action: _pickAndInsertVideo),
                  (
                    key: 'Y',
                    label: 'Скетч',
                    action: () => _openSketchBoardDialog()
                  ),
                  (
                    key: 'U',
                    label: 'Смайл',
                    action: () => _showEditorEmojiPicker(accent)
                  ),
                  (key: 'G', label: 'Таблица', action: _insertTableBlock),
                  (
                    key: 'F',
                    label: 'Ссылка на лист',
                    action: () => _wrapSelectionWithTilde(),
                  ),
                ];




                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_isAltToolbarHintVisible)
                      Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: _atm.surfaceHigh,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: accent.withOpacity(0.32),
                            width: 1,
                          ),
                        ),
                         child: Wrap(
                          spacing: 8,
                          runSpacing: 7,
                          children: altShortcuts.map((item) {
                            return InkWell(
                              borderRadius: BorderRadius.circular(7),
                              onTap: () {
                                setState(
                                    () => _isAltToolbarHintVisible = false);
                                item.action();
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 7, vertical: 3.5),
                                decoration: BoxDecoration(
                                  color: accent.withOpacity(0.10),
                                  borderRadius: BorderRadius.circular(7),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 1),
                                      decoration: BoxDecoration(
                                        color: accent,
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Text(
                                        item.key,
                                        style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.w800,
                                          color: _atm.bg,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      item.label,
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w500,
                                        color: _atm.textMain,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),

                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 5),
                      decoration: BoxDecoration(
                        color: _atm.surfaceHigh,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            // 1. Структура документа (Alt + 1..5)
                            bigBadgeBtn(
                              tip: 'Крупный заголовок (H1)',
                              keyHint: '1',
                              shortLabel: 'H1',
                              text: 'H1',
                              weight: FontWeight.w700,
                              onTap: () => _toggleHeading(level: 1),
                            ),
                            bigBadgeBtn(
                              tip: 'Подзаголовок (H2)',
                              keyHint: '2',
                              shortLabel: 'H2',
                              text: 'H2',
                              onTap: () => _toggleHeading(level: 2),
                            ),
                            iconOnlyBtn(
                              tip: 'Маркированный список',
                              keyHint: '3',
                              shortLabel: 'Список',
                              icon: Icons.format_list_bulleted_rounded,
                              onTap: () => _toggleSelectedLinesList(numbered: false),
                            ),
                            iconOnlyBtn(
                              tip: 'Нумерованный список',
                              keyHint: '4',
                              shortLabel: 'Нумер.',
                              icon: Icons.format_list_numbered_rounded,
                              onTap: () => _toggleSelectedLinesList(numbered: true),
                            ),

                            iconOnlyBtn(
                              tip: 'Разделительная линия',
                              keyHint: '5',
                              shortLabel: 'Линия',
                              icon: Icons.horizontal_rule_rounded,
                              onTap: () => _insertLineSnippet('\n---\n'),
                            ),
                            divider(),

                            // 2. Акценты и выделения (Alt + 6, 7, Q)
                            iconOnlyBtn(
                              tip: 'Маркер выделения (**текст**)',
                              keyHint: '6',
                              shortLabel: 'Маркер',
                              icon: Icons.border_color_outlined,
                              onTap: _toggleInlineMarker,
                            ),

                            iconOnlyBtn(
                              tip: 'Акцентный блок (=* текст *=)',
                              keyHint: '7',
                              shortLabel: 'Блок',
                              icon: Icons.auto_awesome_outlined,
                              onTap: _toggleCalloutBlock,
                            ),
                            bigBadgeBtn(
                              tip: 'Добавить #тег',
                              keyHint: 'Q',
                              shortLabel: 'Тег',
                              text: '#',
                              weight: FontWeight.w700,
                              onTap: _toggleInlineTag,
                            ),
                            divider(),

                            // 3. Ссылки и код (Alt + W, E)
                            iconOnlyBtn(
                              tip: 'Вставить ссылку',
                              keyHint: 'W',
                              shortLabel: 'Ссылка',
                              icon: Icons.link_rounded,
                              onTap: _insertLinkTemplate,
                            ),
                            
                            iconOnlyBtn(
                              tip: 'Блок кода',
                              keyHint: 'E',
                              shortLabel: 'Код',
                              icon: Icons.code_rounded,
                              onTap: _toggleCodeBlock,
                            ),
                            divider(),

                            // 4. Медиа и творчество (Alt + R, T, Y, U)
                            iconOnlyBtn(
                              tip: 'Вставить изображение',
                              keyHint: 'R',
                              shortLabel: 'Картинка',
                              icon: Icons.image_outlined,
                              onTap: _pickAndInsertImage,
                            ),
                            iconOnlyBtn(
                              tip: 'Вставить видео или ссылку',
                              keyHint: 'T',
                              shortLabel: 'Видео',
                              icon: Icons.video_library_outlined,
                              onTap: _pickAndInsertVideo,
                            ),
                            iconOnlyBtn(
                              tip: 'Открыть доску скетчей',
                              keyHint: 'Y',
                              shortLabel: 'Скетч',
                              icon: Icons.draw_rounded,
                              onTap: () => _openSketchBoardDialog(),
                            ),
                            iconOnlyBtn(
                              tip: 'Выбрать смайл',
                              keyHint: 'U',
                              shortLabel: 'Смайл',
                              icon: Icons.emoji_emotions_outlined,
                              onTap: () => _showEditorEmojiPicker(accent),
                            ),
                            iconOnlyBtn(
                              tip: 'Вставить таблицу (до 5 столбцов)',
                              keyHint: 'G',
                              shortLabel: 'Таблица',
                              icon: Icons.table_chart_outlined,
                              onTap: _insertTableBlock,
                            ),
                            iconOnlyBtn(
                              tip: 'Ссылка на другой лист (~фрагмент~)',
                              keyHint: 'F',
                              shortLabel: 'Связь',
                              icon: Icons.auto_stories_outlined,
                              onTap: () => _wrapSelectionWithTilde(),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),





          ]           else ...[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  note.title.isEmpty ? 'Без названия' : note.title,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.4,
                    height: 1.2,
                    color: _atm.textMain,
                  ),
                ),
                const SizedBox(height: 14),
                Divider(
                  height: 1,
                  color: _atm.hairline.withOpacity(0.1),
                ),
              ],
            ),
              const SizedBox(height: 18),
              Expanded(
                child: SingleChildScrollView(
                  controller: _readerScrollCtrl,
                  padding: const EdgeInsets.only(right: 20, bottom: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: segments.map((seg) {


                      if (seg.isImage) {
                        final imgFile = File(seg.content);
                        final isSvg = seg.content.toLowerCase().endsWith('.svg');
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MouseRegion(
                                cursor: SystemMouseCursors.zoomIn,
                                child: GestureDetector(
                                  onTap: () => _showFullImagePreview(
                                      seg.content, seg.imageAlt),
                                  child: imgFile.existsSync()
                                      ? Container(
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(14),
                                            border: Border.all(
                                              color:
                                                  _atm.hairline.withOpacity(0.14),
                                              width: 1,
                                            ),
                                          ),
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(13),
                                            child: ConstrainedBox(
                                              constraints: const BoxConstraints(
                                                maxHeight: 420,
                                                maxWidth: 760,
                                              ),
                                              child: isSvg
                                                  ? SvgPicture.file(
                                                      imgFile,
                                                      fit: BoxFit.scaleDown,
                                                    )
                                                  : Image.file(
                                                      imgFile,
                                                      fit: BoxFit.scaleDown,
                                                    ),
                                            ),
                                          ),
                                        )
                                      : Container(
                                          padding: const EdgeInsets.all(14),
                                          decoration: BoxDecoration(
                                            color: _atm.codeBg,
                                            borderRadius:
                                                BorderRadius.circular(14),
                                          ),
                                          child: Text(
                                            'Файл не найден: ${seg.content}',
                                            style:
                                                TextStyle(color: _atm.textDim),
                                          ),
                                        ),
                                ),
                              ),
                              if (seg.imageAlt.isNotEmpty) ...[
                                const SizedBox(height: 6),
                                Text(
                                  seg.imageAlt,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: _atm.textDim,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        );
                      }


                      if (seg.isSketch) {
                        final sketch = SketchData.decode(seg.content);
                        return Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(
                            color: _atm.codeBg,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: accent.withOpacity(0.24),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(16, 10, 12, 6),
                                child: Row(
                                  children: [
                                    Icon(Icons.draw_rounded,
                                        size: 15, color: accent),
                                    const SizedBox(width: 6),
                                    Text(
                                      'СКЕТЧ',
                                      style: TextStyle(
                                        fontSize: 11,
                                        letterSpacing: 1.0,
                                        fontWeight: FontWeight.w600,
                                        color: accent.withOpacity(0.85),
                                      ),
                                    ),
                                    const Spacer(),
                                    InkWell(
                                      borderRadius: BorderRadius.circular(8),
                                      onTap: () => _openSketchBoardDialog(
                                        initialSketch: sketch,
                                        replaceStart: seg.startOffset,
                                        replaceEnd: seg.endOffset,
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 4),
                                        child: Row(
                                          children: [
                                            Icon(Icons.edit_outlined,
                                                size: 14, color: _atm.textDim),
                                            const SizedBox(width: 4),
                                            Text(
                                              'Дорисовать',
                                              style: TextStyle(
                                                fontSize: 12,
                                                color: _atm.textDim,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              ClipRRect(
                                borderRadius: const BorderRadius.vertical(
                                    bottom: Radius.circular(18)),
                                child: ConstrainedBox(
                                  constraints:
                                      const BoxConstraints(maxHeight: 310),
                                  child: AspectRatio(
                                    aspectRatio: 840 / 540,
                                    child: FittedBox(
                                      fit: BoxFit.contain,
                                      alignment: Alignment.center,
                                      child: SizedBox(
                                        width: 840,
                                        height: 440,
                                        child: CustomPaint(
                                          painter: SketchBoardPainter(
                                            strokes: sketch.strokes,
                                            atm: _atm,
                                            showGrid: true,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }
                      if (seg.isTable) {
                        final rows = seg.content
                            .split('\n')
                            .where((l) => l.trim().isNotEmpty)
                            .map((l) =>
                                l.split('|').map((c) => c.trim()).toList())
                            .toList();
                        if (rows.isEmpty) return const SizedBox.shrink();
                        final colCount = rows.fold<int>(
                            1, (maxC, r) => r.length > maxC ? r.length : maxC);
                        for (final r in rows) {
                          while (r.length < colCount) {
                            r.add('');
                          }
                        }

                        void cycleStatusInReadMode(int rIdx, int cIdx) {
                          final note = _activeNote;
                          if (note == null) return;
                          final updatedRows = rows
                              .map((row) => List<String>.from(row))
                              .toList();
                          final cell = updatedRows[rIdx][cIdx];

                          String curSt = '';
                          String curTxt = cell;
                          if (cell.startsWith('[ok]')) {
                            curSt = '[ok]';
                            curTxt = cell.substring(4).trimLeft();
                          } else if (cell.startsWith('[no]')) {
                            curSt = '[no]';
                            curTxt = cell.substring(4).trimLeft();
                          } else if (cell.startsWith('[warn]')) {
                            curSt = '[warn]';
                            curTxt = cell.substring(6).trimLeft();
                          }

                          if (curSt.isEmpty) return;

                          final nextSt = curSt == '[ok]'
                              ? '[no]'
                              : (curSt == '[no]' ? '[warn]' : '[ok]');

                          updatedRows[rIdx][cIdx] =
                              curTxt.isEmpty ? nextSt : '$nextSt $curTxt';

                          final serialized = updatedRows
                              .map((row) => row.join(' | '))
                              .join('\n');
                          final replacement = ':::table\n$serialized\n:::';

                          setState(() {
                            note.body = note.body.replaceRange(
                                seg.startOffset, seg.endOffset, replacement);
                            note.updatedAt =
                                DateTime.now().millisecondsSinceEpoch;
                            _bodyCtrl.text = note.body;
                          });
                          _saveData();
                          playSound('audio-volume-change');
                        }

                        Widget buildReadCell(
                            String rawCell, int rIdx, int cIdx) {
                          final isHeader = rIdx == 0;
                          Widget? badge;
                          String statusToken = '';
                          String text = rawCell;
                          if (rawCell.startsWith('[ok]')) {
                            statusToken = '[ok]';
                            badge = const Icon(Icons.check_circle_rounded,
                                size: 20, color: Color(0xFF4CAF7D));
                            text = rawCell.substring(4).trimLeft();
                          } else if (rawCell.startsWith('[no]')) {
                            statusToken = '[no]';
                            badge = const Icon(Icons.cancel_rounded,
                                size: 20, color: Color(0xFFE06C75));
                            text = rawCell.substring(4).trimLeft();
                          } else if (rawCell.startsWith('[warn]')) {
                            statusToken = '[warn]';
                            badge = const Icon(Icons.warning_amber_rounded,
                                size: 20, color: Color(0xFFE5C07B));
                            text = rawCell.substring(6).trimLeft();
                          }

                          final numMatch = !isHeader
                              ? RegExp(
                                  r'^([^A-Za-zА-Яа-яЁё\d\-]*?)(-?\d+)([^A-Za-zА-Яа-яЁё\d]*)$',
                                ).firstMatch(text.trim())
                              : null;

                          void stepCellNumber(int delta) {
                            if (numMatch == null || _activeNote == null) return;
                            final prefix = numMatch.group(1)!;
                            final cur = int.parse(numMatch.group(2)!);
                            final suffix = numMatch.group(3)!;
                            final updatedValue = '$prefix${cur + delta}$suffix';
                            final newRawCell = statusToken.isEmpty
                                ? updatedValue
                                : '$statusToken $updatedValue';

                            final oldSerialized = rows
                                .map((row) =>
                                    row.map((cell) => cell.trim()).join(' | '))
                                .join('\n');
                            rows[rIdx][cIdx] = newRawCell;
                            final newSerialized = rows
                                .map((row) =>
                                    row.map((cell) => cell.trim()).join(' | '))
                                .join('\n');

                            final updatedBody = _activeNote!.body.replaceFirst(
                              oldSerialized,
                              newSerialized,
                            );
                            setState(() {
                              _activeNote!.body = updatedBody;
                              _bodyCtrl.text = updatedBody;
                            });
                            _saveData();
                            playSound('audio-volume-change');
                          }

                          return Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 10),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                if (badge != null) ...[
                                  Tooltip(
                                    message: 'Переключить статус',
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(8),
                                      onTap: () =>
                                          cycleStatusInReadMode(rIdx, cIdx),
                                      child: Padding(
                                        padding: const EdgeInsets.all(2),
                                        child: badge,
                                      ),
                                    ),
                                  ),
                                  if (text.isNotEmpty) const SizedBox(width: 8),
                                ],
                                if (text.isNotEmpty)
                                  Expanded(
                                    child: SelectableText.rich(
                                      buildTextWithTagsSpan(
                                        text,
                                        TextStyle(
                                          fontSize: 14.5,
                                          height: 1.4,
                                          fontWeight: isHeader
                                              ? FontWeight.w600
                                              : FontWeight.w400,
                                          color: isHeader
                                              ? accent
                                              : _atm.textMain,
                                        ),
                                        accent,
                                        _selectTagFilter,
                                        onTitleLinkTap:
                                            _openNoteByTitleFragment,
                                      ),
                                      contextMenuBuilder: (ctx, state) =>
                                          _buildLinkAwareContextMenu(
                                              ctx, state, text),
                                    ),
                                  ),
                                if (numMatch != null) ...[

                                  const SizedBox(width: 6),
                                  Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      InkWell(
                                        borderRadius: BorderRadius.circular(5),
                                        onTap: () => stepCellNumber(1),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 3, vertical: 1),
                                          child: Icon(
                                            Icons.keyboard_arrow_up_rounded,
                                            size: 22,
                                            color: _atm.textDim,
                                          ),
                                        ),
                                      ),
                                      InkWell(
                                        borderRadius: BorderRadius.circular(5),
                                        onTap: () => stepCellNumber(-1),
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 3, vertical: 1),
                                          child: Icon(
                                            Icons.keyboard_arrow_down_rounded,
                                            size: 22,
                                            color: _atm.textDim,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ],
                            ),
                          );
                        }



                        return Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(
                            color: _atm.codeBg,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: accent.withOpacity(0.24),
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Table(
                              border: TableBorder.symmetric(
                                inside: BorderSide(
                                  color: _atm.hairline.withOpacity(0.12),
                                  width: 1,
                                ),
                              ),
                              defaultVerticalAlignment:
                                  TableCellVerticalAlignment.middle,
                              children: [
                                for (int r = 0; r < rows.length; r++)
                                  TableRow(
                                    decoration: BoxDecoration(
                                      color: r == 0
                                          ? accent.withOpacity(0.11)
                                          : (r.isEven
                                              ? _atm.surface.withOpacity(0.42)
                                              : Colors.transparent),
                                    ),
                                    children: [
                                      for (int c = 0; c < colCount; c++)
                                        buildReadCell(rows[r][c], r, c),
                                    ],
                                  ),
                              ],
                            ),
                          ),
                        );
                      }





                    if (!seg.isCode) {
                      final lines = seg.content.split('\n');
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: lines.map((line) {
                            final video = LeafVideoEmbed.tryParse(line);
                            if (video != null) {
                              return InlineLeafVideoPlayer(
                                embed: video,
                                accent: accent,
                                surfaceBg: _atm.codeBg,
                                textMain: _atm.textMain,
                                textDim: _atm.textDim,
                              );
                            }
                            final trimmed = line.trim();

                             // Воздушный блок с крупной искоркой справа (=* текст *=)
                            if (trimmed.startsWith('=*') &&
                                trimmed.endsWith('*=') &&
                                trimmed.length > 4) {
                              final calloutText = trimmed
                                  .substring(2, trimmed.length - 2)
                                  .trim();
                              if (calloutText.isEmpty) {
                                return const SizedBox.shrink();
                              }

                              Widget buildSlimHr() {
                                return Container(
                                  height: 1,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        accent.withOpacity(0.45),
                                        accent.withOpacity(0.12),
                                        Colors.transparent,
                                      ],
                                    ),
                                  ),
                                );
                              }

                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 18),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    buildSlimHr(),
                                    Stack(
                                      alignment: Alignment.topLeft,
                                      children: [
                                        Positioned(
                                          left: 4,
                                          top: 12,
                                          child: IgnorePointer(
                                            child: Icon(
                                              Icons.auto_awesome_outlined,
                                              size: 38,
                                              color: accent.withOpacity(0.28),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: double.infinity,
                                          child: Padding(
                                            padding: const EdgeInsets.fromLTRB(
                                                52, 14, 12, 14),
                                            child: SelectableText.rich(
                                              buildTextWithTagsSpan(
                                                calloutText,
                                                TextStyle(
                                                  fontFamily:
                                                      'DejaVu Sans Mono',
                                                  fontFamilyFallback: const [
                                                    'Liberation Mono',
                                                    'monospace',
                                                  ],
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w400,
                                                  height: 1.7,
                                                  letterSpacing: 0.25,
                                                  color: _atm.textMain,
                                                ),
                                                accent,
                                                (clickedTag) =>
                                                    _selectTagFilter(
                                                        clickedTag),
                                                onTitleLinkTap:
                                                    _openNoteByTitleFragment,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),

                                    buildSlimHr(),
                                  ],
                                ),
                              );
                            }



                            if (trimmed == '---' || trimmed == '***') {
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 14),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Container(
                                        height: 1,
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.transparent,
                                              accent.withOpacity(0.45),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12),
                                      child: Icon(
                                        Icons.eco_rounded,
                                        size: 15,
                                        color: accent.withOpacity(0.75),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        height: 1,
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              accent.withOpacity(0.45),
                                              Colors.transparent,
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }



                            if (trimmed.startsWith('## ')) {
                              return Padding(
                                padding:
                                    const EdgeInsets.only(top: 10, bottom: 6),
                                child: SelectableText(
                                  trimmed.substring(3),
                                  style: TextStyle(
                                    fontSize: 18.5,
                                    fontWeight: FontWeight.w600,
                                    color: _atm.textMain,
                                  ),
                                ),
                              );
                            }
                            if (trimmed.startsWith('# ')) {
                              return Padding(
                                padding:
                                    const EdgeInsets.only(top: 14, bottom: 8),
                                child: SelectableText(
                                  trimmed.substring(2),
                                  style: TextStyle(
                                    fontSize: 21,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.2,
                                    color: _atm.textMain,
                                  ),
                                ),
                              );
                            }

                            // Маркированный список (- , * , • )
                            if (trimmed.startsWith('- ') ||
                                trimmed.startsWith('* ') ||
                                trimmed.startsWith('• ')) {
                              final itemText = trimmed.substring(2).trimLeft();
                              return Padding(
                                padding: const EdgeInsets.only(
                                    left: 4, top: 9, bottom: 10),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          top: 8, right: 11),
                                      child: Container(
                                        width: 7,
                                        height: 7,
                                        decoration: BoxDecoration(
                                          color: accent.withOpacity(0.85),
                                          borderRadius: const BorderRadius.only(
                                            topLeft: Radius.circular(6),
                                            bottomRight: Radius.circular(6),
                                            topRight: Radius.circular(1.5),
                                            bottomLeft: Radius.circular(1.5),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: SelectableText.rich(
                                        buildTextWithTagsSpan(
                                          itemText,
                                          TextStyle(
                                            fontSize: 16,
                                            height: 1.55,
                                            color: _atm.textMain,
                                          ),
                                          accent,
                                          (clickedTag) =>
                                              _selectTagFilter(clickedTag),
                                          onTitleLinkTap:
                                              _openNoteByTitleFragment,
                                        ),
                                        contextMenuBuilder: (ctx, state) =>
                                            _buildLinkAwareContextMenu(
                                                ctx, state, itemText),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }


                            // Нумерованный список (1. , 2. , 10. )
                            final numMatch =
                                RegExp(r'^(\d+)\.\s+(.*)$').firstMatch(trimmed);
                            if (numMatch != null) {
                              final numStr = numMatch.group(1)!;
                              final itemText = numMatch.group(2)!;
                              return Padding(
                                padding: const EdgeInsets.only(
                                    left: 4, top: 9, bottom: 10),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      margin: const EdgeInsets.only(
                                          top: 2, right: 11),
                                      padding: const EdgeInsets.only(right: 8),
                                      decoration: BoxDecoration(
                                        border: Border(
                                          right: BorderSide(
                                            color: accent.withOpacity(0.35),
                                            width: 1.5,
                                          ),
                                        ),
                                      ),
                                      child: Text(
                                        numStr.padLeft(2, '0'),
                                        style: TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 0.5,
                                          color: accent,
                                          height: 1.4,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: SelectableText.rich(
                                        buildTextWithTagsSpan(
                                          itemText,
                                          TextStyle(
                                            fontSize: 16,
                                            height: 1.55,
                                            color: _atm.textMain,
                                          ),
                                          accent,
                                          (clickedTag) =>
                                              _selectTagFilter(clickedTag),
                                          onTitleLinkTap:
                                              _openNoteByTitleFragment,
                                        ),
                                        contextMenuBuilder: (ctx, state) =>
                                            _buildLinkAwareContextMenu(
                                                ctx, state, itemText),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }




                            if (trimmed.isEmpty) {
                              return const SizedBox(height: 8);
                            }
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: SelectableText.rich(
                                buildTextWithTagsSpan(
                                  line,
                                  TextStyle(
                                    fontSize: 16,
                                    height: 1.6,
                                    color: _atm.textMain,
                                  ),
                                  accent,
                                  (clickedTag) => _selectTagFilter(clickedTag),
                                  onTitleLinkTap: _openNoteByTitleFragment,
                                ),
                                contextMenuBuilder: (ctx, state) =>
                                    _buildLinkAwareContextMenu(
                                        ctx, state, line),
                              ),
                            );
                          }).toList(),
                        ),
                      );
                    }



                    final isCopied = _copiedCodeBlock == seg.content;
                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: _atm.codeBg,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: accent.withOpacity(0.22),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  seg.language.isEmpty
                                      ? 'CODE'
                                      : seg.language.toUpperCase(),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 11,
                                    letterSpacing: 1.0,
                                    fontWeight: FontWeight.w600,
                                    color: accent.withOpacity(0.85),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              InkWell(
                                borderRadius: BorderRadius.circular(8),
                                onTap: () async {
                                  await Clipboard.setData(
                                      ClipboardData(text: seg.content));
                                  playSound('audio-volume-change');
                                  setState(
                                      () => _copiedCodeBlock = seg.content);
                                  Future.delayed(
                                      const Duration(milliseconds: 1200), () {
                                    if (mounted &&
                                        _copiedCodeBlock == seg.content) {
                                      setState(() => _copiedCodeBlock = null);
                                    }
                                  });
                                },
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        isCopied
                                            ? Icons.check_rounded
                                            : Icons.copy_rounded,
                                        size: 15,
                                        color: isCopied
                                            ? accent
                                            : _atm.textDim,
                                      ),
                                      const SizedBox(width: 5),
                                      Text(
                                        isCopied ? 'Скопировано' : 'Копировать',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: isCopied
                                              ? accent
                                              : _atm.textDim,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          SelectableText.rich(
                            buildHighlightedCodeSpan(seg.content, seg.language,
                                isLight: _atm.isLight),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }




  static const MethodChannel _windowChannel = MethodChannel('nan_leaf/window');
  bool _isWindowMaximized = false;
  bool _enableWinF11TrayHotkey = false;
  bool _isSettingsModalOpen = false;

  void _showSettingsModal() {
    if (_isSettingsModalOpen) {
      Navigator.of(context, rootNavigator: true).maybePop();
      return;
    }
    _isSettingsModalOpen = true;

    final solidBg = Color.alphaBlend(
      _atm.surfaceHigh,
      _atm.bg.withAlpha(255),
    );
    final accent = _atm.leafTint;

    showDialog<void>(
      context: context,
      barrierColor: Colors.black54,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) => Dialog(
          backgroundColor: solidBg,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: BorderSide(color: accent.withOpacity(0.32), width: 1.2),
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Icon(Icons.settings_outlined, size: 20, color: accent),
                      const SizedBox(width: 9),
                      Expanded(
                        child: Text(
                          'Настройки NanLeaf',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: _atm.textMain,
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Закрыть (Esc / Alt + P)',
                        onPressed: () => Navigator.pop(ctx),
                        icon: Icon(Icons.close_rounded,
                            size: 20, color: _atm.textDim),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: _atm.surface.withOpacity(0.65),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: accent.withOpacity(0.20),
                        width: 1,
                      ),
                    ),
                    child: Material(
                      type: MaterialType.transparency,
                      child: SwitchListTile.adaptive(
                        contentPadding: EdgeInsets.zero,
                        activeColor: accent,
                        title: Text(
                          'Сворачивать и раскрывать в трей по Win + F11',
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w500,
                            color: _atm.textMain,
                          ),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            'В GNOME / Zorin OS / Ubuntu работает сразу. В KDE, XFCE и Mint назначьте Win + F11 на команду nanleaf --toggle-tray в настройках системы.',
                            style: TextStyle(
                              fontSize: 12,
                              height: 1.4,
                              color: _atm.textDim,
                            ),
                          ),
                        ),


                        value: _enableWinF11TrayHotkey,
                        onChanged: (val) async {
                          setState(() => _enableWinF11TrayHotkey = val);
                          setModalState(() {});
                          _saveData();
                          try {
                            await _windowChannel.invokeMethod(
                              'setGlobalTrayHotkey',
                              {'enabled': val},
                            );
                          } catch (_) {}
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Align(
                    alignment: Alignment.centerRight,
                    child: FilledButton(
                      autofocus: true,
                      style: FilledButton.styleFrom(
                        backgroundColor: accent,
                        foregroundColor: _atm.bg,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text(
                        'Готово',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ).whenComplete(() => _isSettingsModalOpen = false);
  }


  void _showShortcutsHelpModal() {
    if (_isShortcutsHelpOpen) return;
    _isShortcutsHelpOpen = true;


    final hexBg =
        '#${_atm.leafTint.value.toRadixString(16).substring(2).padLeft(6, '0')}';
    final svgBanner = '''
<svg xmlns="http://w3.org" viewBox="0 0 360 84" width="360" height="84">
  <rect width="360" height="84" rx="18" fill="$hexBg" fill-opacity="0.14"/>
  <circle cx="324" cy="20" r="38" fill="$hexBg" fill-opacity="0.11"/>
  <circle cx="346" cy="68" r="26" fill="$hexBg" fill-opacity="0.16"/>
  <path d="M26 62 C26 32, 56 20, 68 20 C68 44, 52 64, 26 62 Z" fill="$hexBg"/>
  <path d="M26 62 C40 48, 52 37, 64 26" stroke="#FFFFFF" stroke-width="2.2" stroke-linecap="round" stroke-opacity="0.65" fill="none"/>
</svg>
''';


    Widget keyRow(String keys, String desc) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: _atm.surfaceHigh,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: _atm.leafTint.withOpacity(0.35)),
              ),
              child: Text(
                keys,
                style: TextStyle(
                  fontFamily: 'monospace',
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: _atm.leafTint,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                desc,
                style: TextStyle(
                  fontSize: 14.5,
                  color: _atm.textMain,
                ),
              ),
            ),
          ],
        ),
      );
    }

    showDialog(
      context: context,
      builder: (ctx) {
        final maxDialogH = MediaQuery.of(ctx).size.height * 0.85;
        return Dialog(
          backgroundColor: _atm.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: BorderSide(color: _atm.leafTint.withOpacity(0.32)),
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 760,
              maxHeight: maxDialogH,
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: SvgPicture.string(
                          svgBanner,
                          width: double.infinity,
                          height: 80,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 88, right: 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Шпаргалка NanLeaf',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: _atm.textMain,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'Горячие клавиши для удобства!)',
                              style: TextStyle(
                                fontSize: 13.5,
                                color: _atm.textDim,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Flexible(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.only(right: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'НАВИГАЦИЯ И ПОИСК',
                                  style: TextStyle(
                                    fontSize: 12,
                                    letterSpacing: 1.0,
                                    fontWeight: FontWeight.w600,
                                    color: _atm.textDim,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                keyRow('Ctrl + N', 'Создать новый лист'),
                                keyRow('Alt + K', 'Новая категория'),
                                keyRow('Ctrl + F / Tab', 'Глобальный поиск'),
                                keyRow('Tab / Enter', 'Выбор и открытие листа'),
                                keyRow('Пробел', 'Листать закреплённые листы'),
                                keyRow('Backspace / Esc', 'Вернуться на главную'),
                                keyRow('Alt + O', 'Оглавление листа (в Zen)'),
                                keyRow('Alt + ← / →', 'Соседний лист'),
                                keyRow('Ctrl + / − / Колесо', 'Масштаб блоков / текста'),
                                keyRow('Ctrl + Del', 'Удалить лист'),
                                keyRow('Alt + P', 'Открыть / закрыть настройки'),
                                keyRow('WIN + F11 / Ctrl + H', 'В трей / эта шпаргалка'),
                                keyRow('Esc', 'Назад / закрыть окно'),
                              ],

                            ),
                          ),
                          const SizedBox(width: 28),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'РЕДАКТОР И ОКНО',
                                  style: TextStyle(
                                    fontSize: 12,
                                    letterSpacing: 1.0,
                                    fontWeight: FontWeight.w600,
                                    color: _atm.textDim,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                keyRow('Alt + N', 'Редактировать / Готово'),
                                keyRow('Alt (удержать)', 'Панель редактора'),
                                keyRow('Alt + /', '#тег (или на выделение)'),
                                keyRow('Alt + F / ~текст~', 'Связь с другим листом'),
                                keyRow('global / глобал', 'Поиск по всем категориям'),
                                keyRow('Alt + M', 'Выбрать значок листа'),
                                keyRow('Alt + ↑ / ↓', 'Сменить категорию (главная / лист)'),
                                keyRow('Alt + Del', 'Удалить выбранную категорию'),
                                keyRow('Alt + Z', 'Zen-чтение (фокус)'),
                                keyRow('-  или  1.', 'Маркированный / нумер. список'),
                                keyRow('#  или  ##', 'Заголовок / подзаголовок'),
                                keyRow('**текст**  /  =* *=', 'Маркер / акцентный блок'),
                                keyRow('▲ / ▼ в таблице', 'Счётчик чисел (просмотр)'),
                                keyRow('1–8 / Ctrl+Z', 'Инструменты скетча'),
                              ],


                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: Text(
                        'Понятно (Esc)',
                        style: TextStyle(
                          fontSize: 14.5,
                          color: _atm.leafTint,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    ).whenComplete(() => _isShortcutsHelpOpen = false);
  }




  Widget _buildCustomWindowBar() {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onPanStart: (_) => _windowChannel.invokeMethod('startDrag'),
      onDoubleTap: () {
        _windowChannel.invokeMethod('toggleMaximize');
        setState(() => _isWindowMaximized = !_isWindowMaximized);
      },
      child: Container(
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: _atm.surface.withOpacity(0.92),
          border: Border(
            bottom: BorderSide(
              color: _atm.hairline.withOpacity(0.06),
              width: 1,
            ),
          ),
        ),
        child: Row(
          children: [
            Tooltip(
              message: 'Шпаргалка по клавишам (Ctrl + H)',
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: _showShortcutsHelpModal,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: _atm.leafTint.withOpacity(0.14),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.help_outline_rounded,
                            size: 13.5, color: _atm.leafTint),
                        const SizedBox(width: 5),
                        Text(
                          'Клавиши',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                            color: _atm.leafTint,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Tooltip(
              message: 'Настройки приложения',
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: _showSettingsModal,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: _atm.leafTint.withOpacity(0.14),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.settings_outlined,
                            size: 13.5, color: _atm.leafTint),
                        const SizedBox(width: 5),
                        Text(
                          'Настройки',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                            color: _atm.leafTint,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const Spacer(),
            _buildWindowControlButton(
              icon: Icons.south_east_rounded,
              iconSize: 15,
              tooltip: 'Спрятать в трей (Win + F11)',
              onTap: () {
                if (_isEditing) _saveActiveNote();
                _windowChannel.invokeMethod('hideToTray');
              },
            ),


            const SizedBox(width: 4),
            _buildWindowControlButton(
              icon: Icons.remove_rounded,
              tooltip: 'Свернуть',
              onTap: () => _windowChannel.invokeMethod('minimize'),
            ),
            const SizedBox(width: 4),
            _buildWindowControlButton(
              icon: _isWindowMaximized
                  ? Icons.filter_none_rounded
                  : Icons.crop_square_rounded,
              iconSize: _isWindowMaximized ? 13.5 : 15,
              tooltip: _isWindowMaximized ? 'Поменьше' : 'На весь экран',
              onTap: () {
                _windowChannel.invokeMethod('toggleMaximize');
                setState(() => _isWindowMaximized = !_isWindowMaximized);
              },
            ),
            const SizedBox(width: 4),
            _buildWindowControlButton(
              icon: Icons.close_rounded,
              tooltip: 'Закрыть',
              isClose: true,
              onTap: () => _windowChannel.invokeMethod('close'),
            ),
          ],
        ),
      ),
    );
  }




  Widget _buildWindowControlButton({
    required IconData icon,
    required String tooltip,
    required VoidCallback onTap,
    double iconSize = 16,
    bool isClose = false,
  }) {
    return Tooltip(
      message: tooltip,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            width: 26,
            height: 24,
            decoration: BoxDecoration(
              color: isClose
                  ? Colors.redAccent.withOpacity(0.12)
                  : _atm.surfaceHigh.withOpacity(0.75),
              borderRadius: BorderRadius.circular(7),
            ),
            child: Icon(
              icon,
              size: iconSize,
              color: isClose ? Colors.redAccent.shade200 : _atm.textDim,
            ),
          ),
        ),
      ),
    );
  }





  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final showSidebar =
        !(_activeNote != null && _isZenMode) && screenWidth >= 660;

    return Listener(
      onPointerSignal: _handleCtrlWheel,
      child: CallbackShortcuts(
        bindings: <ShortcutActivator, VoidCallback>{
          const SingleActivator(LogicalKeyboardKey.keyF, control: true):
              _showGlobalCommandSearch,
          const SingleActivator(LogicalKeyboardKey.equal, control: true): () =>
              _activeNote == null
                  ? _changeGardenScale(0.10)
                  : _changeFontScale(0.05),
          const SingleActivator(LogicalKeyboardKey.minus, control: true): () =>
              _activeNote == null
                  ? _changeGardenScale(-0.10)
                  : _changeFontScale(-0.05),
          const SingleActivator(LogicalKeyboardKey.digit0, control: true): () =>
              _activeNote == null
                  ? _changeGardenScale(1.0 - _gardenScale)
                  : _changeFontScale(1.0 - _fontScale),
          const SingleActivator(LogicalKeyboardKey.escape): _handleEscapeKey,
        },

        child: Focus(
          autofocus: true,
          child: Theme(
            data:
                (_atm.isLight ? ThemeData.light() : ThemeData.dark()).copyWith(
              scaffoldBackgroundColor: _atm.bg,
              textSelectionTheme: TextSelectionThemeData(
                cursorColor: _atm.leafTint,
                selectionColor: _atm.leafTint.withOpacity(0.25),
              ),
              iconButtonTheme: _atm.name == 'Новогодняя сказка'
                  ? const IconButtonThemeData(
                      style: ButtonStyle(
                        mouseCursor:
                            WidgetStatePropertyAll(SystemMouseCursors.none),
                      ),
                    )
                  : null,
              filledButtonTheme: _atm.name == 'Новогодняя сказка'
                  ? const FilledButtonThemeData(
                      style: ButtonStyle(
                        mouseCursor:
                            WidgetStatePropertyAll(SystemMouseCursors.none),
                      ),
                    )
                  : null,
              textButtonTheme: _atm.name == 'Новогодняя сказка'
                  ? const TextButtonThemeData(
                      style: ButtonStyle(
                        mouseCursor:
                            WidgetStatePropertyAll(SystemMouseCursors.none),
                      ),
                    )
                  : null,
            ),
            child: Scaffold(
              backgroundColor: _atm.bg,
              body: _wrapWithResizeEdges(
                MouseRegion(
                  cursor: _atm.name == 'Новогодняя сказка'
                      ? SystemMouseCursors.none
                      : MouseCursor.defer,
                  child: Stack(
                    children: [
                      if (_atm.name != 'Новогодняя сказка')
                        Positioned.fill(
                          child: CustomPaint(
                            painter:
                                BotanicalCanvasPainter(tint: _atm.leafTint),
                          ),
                        ),
                      SafeArea(
                        child: Column(
                          children: [
                            _buildCustomWindowBar(),
                            Expanded(
                              child: LayoutBuilder(
                                builder: (context, viewport) {
                                  final content = Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      if (showSidebar) _buildLeftStem(),
                                      Expanded(
                                        child: Padding(
                                          padding: EdgeInsets.fromLTRB(
                                            showSidebar ? 24 : 36,
                                            20,
                                            showSidebar ? 24 : 36,
                                            18,
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.stretch,
                                            children: [
                                              if (_activeNote == null) ...[
                                                _buildFloatingSearchBar(),
                                                const SizedBox(height: 18),
                                                Expanded(
                                                    child: _buildGardenGrid()),
                                              ] else
                                                Expanded(
                                                  child: Center(
                                                    child: ConstrainedBox(
                                                      constraints:
                                                          BoxConstraints(
                                                        maxWidth: _isZenMode
                                                            ? (_isReaderDrawerOpen &&
                                                                    !_isEditing
                                                                ? 1440
                                                                : 1160)
                                                            : double.infinity,
                                                      ),
                                                      child: Row(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .stretch,
                                                        children: [
                                                          Expanded(
                                                            child: MediaQuery(
                                                              data: MediaQuery
                                                                      .of(context)
                                                                  .copyWith(
                                                                textScaler:
                                                                    TextScaler
                                                                        .linear(
                                                                            _fontScale),
                                                              ),
                                                              child:
                                                                  _buildLeafReaderAndEditor(),
                                                            ),
                                                          ),
                                                          if (_isReaderDrawerOpen &&
                                                              !_isEditing &&
                                                              _isZenMode &&
                                                              screenWidth >=
                                                                  900 &&
                                                              _activeNote !=
                                                                  null) ...[
                                                            const SizedBox(
                                                                width: 14),
                                                            _buildReaderSideDrawer(
                                                                _activeNote!),
                                                          ],
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  );

                              if (viewport.maxHeight < 380) {
                                return SingleChildScrollView(
                                  child: SizedBox(height: 380, child: content),
                                );
                              }
                              return content;
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (_atm.name == 'Новогодняя сказка')
                    Positioned.fill(
                      child: _WinterHolidayBackdrop(accent: _atm.leafTint),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  ),
);
}



  Widget _wrapWithResizeEdges(Widget child) {
    if (_isWindowMaximized) return child;
    return Stack(
      children: [
        child,
        Positioned(
          left: 0,
          top: 0,
          bottom: 8,
          width: 6,
          child: MouseRegion(
            cursor: SystemMouseCursors.resizeLeftRight,
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onPanStart: (_) =>
                  _windowChannel.invokeMethod('startResize', 'left'),
            ),
          ),
        ),
        Positioned(
          right: 0,
          top: 0,
          bottom: 8,
          width: 6,
          child: MouseRegion(
            cursor: SystemMouseCursors.resizeLeftRight,
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onPanStart: (_) =>
                  _windowChannel.invokeMethod('startResize', 'right'),
            ),
          ),
        ),
        Positioned(
          left: 8,
          right: 8,
          bottom: 0,
          height: 6,
          child: MouseRegion(
            cursor: SystemMouseCursors.resizeUpDown,
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onPanStart: (_) =>
                  _windowChannel.invokeMethod('startResize', 'bottom'),
            ),
          ),
        ),
        Positioned(
          right: 0,
          bottom: 0,
          width: 14,
          height: 14,
          child: MouseRegion(
            cursor: SystemMouseCursors.resizeUpLeftDownRight,
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onPanStart: (_) =>
                  _windowChannel.invokeMethod('startResize', 'bottomRight'),
            ),
          ),
        ),
      ],
    );
  }
}






class _CursorSparkle {
  final Offset pos;
  final double bornProgress;
  final double radius;
  final Color color;

  const _CursorSparkle({
    required this.pos,
    required this.bornProgress,
    required this.radius,
    required this.color,
  });
}

class _WinterHolidayBackdrop extends StatefulWidget {
  final Color accent;
  const _WinterHolidayBackdrop({required this.accent});

  @override
  State<_WinterHolidayBackdrop> createState() => _WinterHolidayBackdropState();
}

class _WinterHolidayBackdropState extends State<_WinterHolidayBackdrop>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final List<_SnowFlakeData> _flakes;
  final ValueNotifier<Offset?> _cursorNotifier = ValueNotifier<Offset?>(null);
  bool _isClickable = false;
  DateTime _lastHitTest = DateTime.fromMillisecondsSinceEpoch(0);

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 30),
    )..repeat();

    final rng = math.Random(2027);
    _flakes = List.generate(12, (i) {
      return _SnowFlakeData(
        xRatio: rng.nextDouble(),
        yOffset: rng.nextDouble(),
        radius: 5.5 + rng.nextDouble() * 5.5,
        speed: 0.4 + rng.nextDouble() * 0.55,
        drift: 18.0 + rng.nextDouble() * 24.0,
        phase: rng.nextDouble() * math.pi * 2,
        opacity: 0.50 + rng.nextDouble() * 0.35,
      );
    });
  }

  void _updatePointer(Offset pos) {
    _cursorNotifier.value = pos;

    final now = DateTime.now();
    if (now.difference(_lastHitTest).inMilliseconds < 45) return;
    _lastHitTest = now;

    SystemChannels.mouseCursor.invokeMethod<void>(
      'activateSystemCursor',
      const <String, dynamic>{'device': 1, 'kind': 'none'},
    );

    final hitResult = HitTestResult();
    WidgetsBinding.instance.hitTestInView(
      hitResult,
      pos,
      View.of(context).viewId,
    );
    bool foundClick = false;
    for (final entry in hitResult.path) {
      final target = entry.target;
      if (target is RenderMouseRegion &&
          target.cursor == SystemMouseCursors.click) {
        foundClick = true;
        break;
      }
    }
    _isClickable = foundClick;
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _cursorNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerHover: (e) => _updatePointer(e.localPosition),
      onPointerMove: (e) => _updatePointer(e.localPosition),
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: Listenable.merge([_ctrl, _cursorNotifier]),
          builder: (context, _) {
            return CustomPaint(
              painter: _WinterScenePainter(
                progress: _ctrl.value,
                flakes: _flakes,
                accent: widget.accent,
                cursorPos: _cursorNotifier.value,
                isClickable: _isClickable,
              ),
              size: Size.infinite,
            );
          },
        ),
      ),
    );
  }
}



class _SnowFlakeData {
  final double xRatio;
  final double yOffset;
  final double radius;
  final double speed;
  final double drift;
  final double phase;
  final double opacity;

  const _SnowFlakeData({
    required this.xRatio,
    required this.yOffset,
    required this.radius,
    required this.speed,
    required this.drift,
    required this.phase,
    required this.opacity,
  });
}

class _WinterScenePainter extends CustomPainter {
  final double progress;
  final List<_SnowFlakeData> flakes;
  final Color accent;
  final Offset? cursorPos;
  final bool isClickable;

  const _WinterScenePainter({
    required this.progress,
    required this.flakes,
    required this.accent,
    required this.cursorPos,
    this.isClickable = false,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    if (w <= 0 || h <= 0) return;



    // 1. Дальний сугроб
    final backDrift = Path()
      ..moveTo(0, h)
      ..lineTo(0, h - 54)
      ..quadraticBezierTo(w * 0.24, h - 92, w * 0.52, h - 58)
      ..quadraticBezierTo(w * 0.78, h - 26, w, h - 68)
      ..lineTo(w, h)
      ..close();
    canvas.drawPath(
      backDrift,
      Paint()..color = const Color(0xFFDCE5EE).withOpacity(0.75),
    );

    // 2. Передний снежный сугроб
    final frontDrift = Path()
      ..moveTo(0, h)
      ..lineTo(0, h - 32)
      ..quadraticBezierTo(w * 0.30, h - 14, w * 0.62, h - 46)
      ..quadraticBezierTo(w * 0.85, h - 68, w, h - 36)
      ..lineTo(w, h)
      ..close();
    canvas.drawPath(
      frontDrift,
      Paint()..color = const Color(0xFFFFFFFF).withOpacity(0.92),
    );

    // 3. Дедушка Мороз слева от ёлки (с посохом и мешком подарков)
    final dmX = w - 210;
    final dmY = h - 34;

    // Мешок с подарками за спиной
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(dmX - 24, dmY - 22),
        width: 26,
        height: 34,
      ),
      Paint()..color = const Color(0xFF96281B),
    );
    // Золотая завязка мешка
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(dmX - 21, dmY - 36),
          width: 12,
          height: 4,
        ),
        const Radius.circular(2),
      ),
      Paint()..color = const Color(0xFFF4B400),
    );

    // Красная шуба Деда Мороза
    final coatPath = Path()
      ..moveTo(dmX - 18, dmY)
      ..lineTo(dmX + 18, dmY)
      ..lineTo(dmX + 12, dmY - 52)
      ..lineTo(dmX - 12, dmY - 52)
      ..close();
    canvas.drawPath(coatPath, Paint()..color = accent);

    // Белая меховая оторочка по низу и центру шубы
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(dmX, dmY - 3),
          width: 38,
          height: 7,
        ),
        const Radius.circular(3.5),
      ),
      Paint()..color = const Color(0xFFFFFFFF),
    );
    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(dmX, dmY - 26),
        width: 5.5,
        height: 44,
      ),
      Paint()..color = const Color(0xFFFFFFFF),
    );

    // Пояс
    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(dmX, dmY - 28),
        width: 28,
        height: 5,
      ),
      Paint()..color = const Color(0xFF2B3137),
    );
    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(dmX, dmY - 28),
        width: 7,
        height: 6,
      ),
      Paint()..color = const Color(0xFFF4B400),
    );

    // Голова, румянец и глаза
    canvas.drawCircle(
      Offset(dmX, dmY - 62),
      10.5,
      Paint()..color = const Color(0xFFFAD7B8),
    );
    canvas.drawCircle(
      Offset(dmX - 3.5, dmY - 64),
      1.4,
      Paint()..color = const Color(0xFF2B3137),
    );
    canvas.drawCircle(
      Offset(dmX + 3.5, dmY - 64),
      1.4,
      Paint()..color = const Color(0xFF2B3137),
    );
    // Красный нос
    canvas.drawCircle(
      Offset(dmX, dmY - 61),
      2.2,
      Paint()..color = const Color(0xFFE74C3C),
    );

    // Пышная белая борода
    final beardPath = Path()
      ..moveTo(dmX - 11, dmY - 60)
      ..quadraticBezierTo(dmX - 13, dmY - 40, dmX, dmY - 34)
      ..quadraticBezierTo(dmX + 13, dmY - 40, dmX + 11, dmY - 60)
      ..close();
    canvas.drawPath(beardPath, Paint()..color = const Color(0xFFFFFFFF));

    // Красная шапка Деда Мороза с белой опушкой и помпоном
    final dmHat = Path()
      ..moveTo(dmX - 11, dmY - 69)
      ..lineTo(dmX + 11, dmY - 69)
      ..lineTo(dmX - 4, dmY - 87)
      ..close();
    canvas.drawPath(dmHat, Paint()..color = accent);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(dmX, dmY - 69),
          width: 24,
          height: 6,
        ),
        const Radius.circular(3),
      ),
      Paint()..color = const Color(0xFFFFFFFF),
    );
    canvas.drawCircle(
      Offset(dmX - 5, dmY - 88),
      3.5,
      Paint()..color = const Color(0xFFFFFFFF),
    );

    // Волшебный посох в правой руке со звездой на вершине
    final staffX = dmX + 21;
    canvas.drawLine(
      Offset(staffX, dmY),
      Offset(staffX, dmY - 84),
      Paint()
        ..color = const Color(0xFF8D6E63)
        ..strokeWidth = 3.0
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(
      Offset(staffX, dmY - 86),
      5.5,
      Paint()..color = const Color(0xFFF4B400),
    );
    canvas.drawCircle(
      Offset(staffX, dmY - 86),
      9.0,
      Paint()..color = const Color(0xFFF4B400).withOpacity(0.28),
    );

    // 4. Новогодняя ёлка справа от Деда Мороза
    final treeBaseX = w - 135;
    final treeBaseY = h - 36;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(treeBaseX, treeBaseY - 6),
          width: 12,
          height: 18,
        ),
        const Radius.circular(3),
      ),
      Paint()..color = const Color(0xFF6D4C41),
    );

    void drawTreeTier(double topY, double bottomY, double halfWidth, Color c) {
      final path = Path()
        ..moveTo(treeBaseX, topY)
        ..lineTo(treeBaseX - halfWidth, bottomY)
        ..quadraticBezierTo(
            treeBaseX, bottomY + 6, treeBaseX + halfWidth, bottomY)
        ..close();
      canvas.drawPath(path, Paint()..color = c);
    }

    drawTreeTier(treeBaseY - 68, treeBaseY - 14, 42, const Color(0xFF236B48));
    drawTreeTier(treeBaseY - 98, treeBaseY - 42, 33, const Color(0xFF2A7D55));
    drawTreeTier(treeBaseY - 126, treeBaseY - 72, 23, const Color(0xFF339164));

    final starCenter = Offset(treeBaseX, treeBaseY - 131);
    canvas.drawCircle(
      starCenter,
      6.5,
      Paint()..color = const Color(0xFFF4B400),
    );

    final ornaments = <Offset>[
      Offset(treeBaseX - 14, treeBaseY - 30),
      Offset(treeBaseX + 16, treeBaseY - 26),
      Offset(treeBaseX - 6, treeBaseY - 54),
      Offset(treeBaseX + 12, treeBaseY - 58),
      Offset(treeBaseX - 8, treeBaseY - 82),
      Offset(treeBaseX + 7, treeBaseY - 92),
    ];
    for (int i = 0; i < ornaments.length; i++) {
      final color = i.isEven ? accent : const Color(0xFFF4B400);
      canvas.drawCircle(ornaments[i], 3.4, Paint()..color = color);
    }

    // 5. Снеговик справа от ёлки
    final smX = w - 68;
    final smY = h - 30;
    final snowBodyPaint = Paint()..color = const Color(0xFFFFFFFF);
    final snowOutline = Paint()
      ..color = const Color(0xFFCFD9E3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3;

    canvas.drawCircle(Offset(smX, smY - 16), 20, snowBodyPaint);
    canvas.drawCircle(Offset(smX, smY - 16), 20, snowOutline);

    canvas.drawCircle(Offset(smX, smY - 45), 15, snowBodyPaint);
    canvas.drawCircle(Offset(smX, smY - 45), 15, snowOutline);

    canvas.drawCircle(Offset(smX, smY - 68), 11, snowBodyPaint);
    canvas.drawCircle(Offset(smX, smY - 68), 11, snowOutline);

    final darkPaint = Paint()..color = const Color(0xFF2B3137);
    canvas.drawCircle(Offset(smX, smY - 49), 1.8, darkPaint);
    canvas.drawCircle(Offset(smX, smY - 41), 1.8, darkPaint);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(smX, smY - 57),
          width: 21,
          height: 5.5,
        ),
        const Radius.circular(3),
      ),
      Paint()..color = accent,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(smX + 4, smY - 56, 5, 13),
        const Radius.circular(2.5),
      ),
      Paint()..color = accent,
    );

    canvas.drawCircle(Offset(smX - 3.8, smY - 70), 1.5, darkPaint);
    canvas.drawCircle(Offset(smX + 3.8, smY - 70), 1.5, darkPaint);

    final nose = Path()
      ..moveTo(smX, smY - 67.5)
      ..lineTo(smX - 9, smY - 65.5)
      ..lineTo(smX, smY - 64.5)
      ..close();
    canvas.drawPath(nose, Paint()..color = const Color(0xFFE67E22));

    final hat = Path()
      ..moveTo(smX - 10, smY - 76)
      ..lineTo(smX + 10, smY - 76)
      ..lineTo(smX + 2, smY - 91)
      ..close();
    canvas.drawPath(hat, Paint()..color = accent);
    canvas.drawCircle(Offset(smX + 2, smY - 92), 3.0, snowBodyPaint);

    // 6. Падающие ажурные снежинки (12 шт., без пересоздания Paint в цикле)
    final flakeOutlinePaint = Paint()
      ..strokeWidth = 1.8
      ..strokeCap = StrokeCap.round;
    final flakeCorePaint = Paint()
      ..strokeWidth = 1.1
      ..strokeCap = StrokeCap.round;

    void drawSnowflakeCrystal(
        Offset center, double r, double angle, double alpha) {
      flakeOutlinePaint.color =
          const Color(0xFF7FA6C9).withOpacity(alpha * 0.65);
      flakeCorePaint.color = const Color(0xFFFFFFFF).withOpacity(alpha);

      for (int k = 0; k < 6; k++) {
        final theta = angle + k * (math.pi / 3);
        final dir = Offset(math.cos(theta), math.sin(theta));
        final tip = center + dir * r;

        canvas.drawLine(center, tip, flakeOutlinePaint);
        canvas.drawLine(center, tip, flakeCorePaint);

        final branchBase = center + dir * (r * 0.58);
        final branchLen = r * 0.34;
        for (final sign in [-1.0, 1.0]) {
          final bAngle = theta + sign * (math.pi / 4);
          final bEnd = branchBase +
              Offset(math.cos(bAngle), math.sin(bAngle)) * branchLen;
          canvas.drawLine(branchBase, bEnd, flakeOutlinePaint);
          canvas.drawLine(branchBase, bEnd, flakeCorePaint);
        }
      }
    }

    for (final f in flakes) {
      final t = (progress * f.speed + f.yOffset) % 1.0;
      final y = t * (h + 30) - 15;
      final sway = math.sin(t * math.pi * 4 + f.phase) * f.drift;
      final x = (f.xRatio * w + sway) % w;
      final spin =
          progress * math.pi * 2 * (f.speed > 0.65 ? 1 : -1) + f.phase;

      drawSnowflakeCrystal(Offset(x, y), f.radius, spin, f.opacity);
    }

    // 7. Крупный красный новогодний курсор (стрелка / новогодняя варежка)
    if (cursorPos != null) {
      final p = cursorPos!;
      if (isClickable) {
        // Новогодняя красная рука-указатель с белой меховой манжетой
        final handPath = Path()
          ..moveTo(p.dx, p.dy)
          ..lineTo(p.dx, p.dy + 15)
          ..lineTo(p.dx - 4.5, p.dy + 12)
          ..quadraticBezierTo(
              p.dx - 7.5, p.dy + 14.5, p.dx - 4.0, p.dy + 18.5)
          ..lineTo(p.dx + 1.5, p.dy + 25.5)
          ..lineTo(p.dx + 13.5, p.dy + 25.5)
          ..lineTo(p.dx + 15.5, p.dy + 14.5)
          ..quadraticBezierTo(
              p.dx + 15.5, p.dy + 10.5, p.dx + 11.5, p.dy + 10.5)
          ..lineTo(p.dx + 11.5, p.dy + 9.0)
          ..quadraticBezierTo(
              p.dx + 11.5, p.dy + 7.5, p.dx + 8.0, p.dy + 7.5)
          ..lineTo(p.dx + 8.0, p.dy + 6.5)
          ..quadraticBezierTo(p.dx + 8.0, p.dy + 5.0, p.dx + 4.8, p.dy + 5.0)
          ..lineTo(p.dx + 4.8, p.dy)
          ..quadraticBezierTo(p.dx + 2.4, p.dy - 1.5, p.dx, p.dy)
          ..close();

        canvas.drawPath(
          handPath.shift(const Offset(1.5, 1.8)),
          Paint()..color = Colors.black.withOpacity(0.24),
        );
        canvas.drawPath(handPath, Paint()..color = accent);
        canvas.drawPath(
          handPath,
          Paint()
            ..color = const Color(0xFFFFFFFF)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.0
            ..strokeJoin = StrokeJoin.round,
        );
        // Белая меховая манжета снизу
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(p.dx + 0.5, p.dy + 23.0, 14.0, 5.2),
            const Radius.circular(2.6),
          ),
          Paint()..color = const Color(0xFFFFFFFF),
        );
      } else {
        // Крупная красная новогодняя стрелка
        final arrowPath = Path()
          ..moveTo(p.dx, p.dy)
          ..lineTo(p.dx, p.dy + 27)
          ..lineTo(p.dx + 6.8, p.dy + 20.5)
          ..lineTo(p.dx + 12.0, p.dy + 30.5)
          ..lineTo(p.dx + 15.8, p.dy + 28.4)
          ..lineTo(p.dx + 10.5, p.dy + 18.4)
          ..lineTo(p.dx + 19.2, p.dy + 18.4)
          ..close();

        canvas.drawPath(
          arrowPath.shift(const Offset(1.5, 1.8)),
          Paint()..color = Colors.black.withOpacity(0.24),
        );
        canvas.drawPath(arrowPath, Paint()..color = accent);
        canvas.drawPath(
          arrowPath,
          Paint()
            ..color = const Color(0xFFFFFFFF)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2.0
            ..strokeJoin = StrokeJoin.round,
        );
        // Белый помпончик на хвосте
        canvas.drawCircle(
          Offset(p.dx + 14.5, p.dy + 30.2),
          3.2,
          Paint()..color = const Color(0xFFFFFFFF),
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant _WinterScenePainter oldDelegate) => true;
}


class _SvgRichTextController extends TextEditingController {
  Color iconColor;
  final List<String> svgPaths;

  _SvgRichTextController({
    super.text,
    this.iconColor = const Color(0xFF4CAF50),
    this.svgPaths = const [],
  });

  static String encodeToGlyphs(String raw, List<String> svgPaths) {
    if (!raw.contains(':svg:') || svgPaths.isEmpty) return raw;
    return raw.replaceAllMapped(RegExp(r':svg:([A-Za-z0-9_-]+):'), (m) {
      final name = m.group(1)!;
      final idx = svgPaths.indexWhere(
        (p) => p.split('/').last.replaceAll('.svg', '') == name,
      );
      if (idx == -1) return m.group(0)!;
      return String.fromCharCode(0xE000 + idx);
    });
  }

  static String decodeFromGlyphs(String text, List<String> svgPaths) {
    if (svgPaths.isEmpty) return text;
    final sb = StringBuffer();
    for (final code in text.runes) {
      if (code >= 0xE000 && code < 0xE000 + svgPaths.length) {
        final idx = code - 0xE000;
        final name = svgPaths[idx].split('/').last.replaceAll('.svg', '');
        sb.write(':svg:$name:');
      } else {
        sb.writeCharCode(code);
      }
    }
    return sb.toString();
  }

  @override
  set value(TextEditingValue newValue) {
    if (newValue.text.contains(':svg:') && svgPaths.isNotEmpty) {
      final converted = encodeToGlyphs(newValue.text, svgPaths);
      if (converted != newValue.text) {
        final diff = newValue.text.length - converted.length;
        final nextOffset =
            (newValue.selection.baseOffset - diff).clamp(0, converted.length);
        super.value = TextEditingValue(
          text: converted,
          selection: TextSelection.collapsed(offset: nextOffset),
        );
        return;
      }
    }
    super.value = newValue;
  }

  @override
  TextSpan buildTextSpan({
    required BuildContext context,
    TextStyle? style,
    required bool withComposing,
  }) {
    final baseStyle = style ?? const TextStyle();
    final raw = text;
    bool hasGlyph = false;
    for (final code in raw.runes) {
      if (code >= 0xE000 && code < 0xE000 + svgPaths.length) {
        hasGlyph = true;
        break;
      }
    }
    if (!hasGlyph) {
      return TextSpan(style: baseStyle, text: raw);
    }

    final spans = <InlineSpan>[];
    final buf = StringBuffer();
    final size = (baseStyle.fontSize ?? 16) * 1.15;

    for (final code in raw.runes) {
      if (code >= 0xE000 && code < 0xE000 + svgPaths.length) {
        if (buf.isNotEmpty) {
          spans.add(TextSpan(text: buf.toString()));
          buf.clear();
        }
        final assetPath = svgPaths[code - 0xE000];
        spans.add(
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 1),
              child: SvgPicture.asset(
                assetPath,
                width: size,
                height: size,
                colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
              ),
            ),
          ),
        );
      } else {
        buf.writeCharCode(code);
      }
    }

    if (buf.isNotEmpty) {
      spans.add(TextSpan(text: buf.toString()));
    }

    return TextSpan(style: baseStyle, children: spans);
  }
}





