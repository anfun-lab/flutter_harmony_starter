import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PermissionRequestDialog extends StatelessWidget {
  final String title;
  final String content;
  final IconData? icon;

  const PermissionRequestDialog({
    super.key,
    required this.title,
    required this.content,
    this.icon,
  });

  static Future<bool> show(
    BuildContext context, {
    required List<Permission> permissions,
    String? title,
    String? content,
    IconData? icon,
  }) async {
    assert(permissions.isNotEmpty);

    // 先判断权限是否已经被授予
    bool allGranted = true;
    for (var permission in permissions) {
      // 如果权限被永久拒绝，直接返回false
      if (await permission.isPermanentlyDenied) {
        return false;
      }
      // 如果有任一权限未被授予，标记为未全部授予
      if (!await permission.isGranted) {
        allGranted = false;
        break;
      }
    }
    if (allGranted) {
      return true;
    }

    final info = _getPermissionDefaultInfo(permissions);
    final displayTitle = title ?? info.title;
    final displayContent = content ?? info.content;
    final displayIcon = icon ?? info.icon;
    if (!context.mounted) {
      return false;
    }

    final bool? shouldRequest = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useRootNavigator: true,
      isDismissible: false,
      backgroundColor: Colors.transparent,
      builder: (context) => PermissionRequestDialog(
        title: displayTitle,
        content: displayContent,
        icon: displayIcon,
      ),
    );

    if (shouldRequest == true) {
      final statuses = await permissions.request();
      return statuses.values.every((status) => status.isGranted);
    }
    return false;
  }

  static _PermissionDefaultInfo _getPermissionDefaultInfo(
      List<Permission> permissions) {
    if (permissions.isEmpty) {
      return _PermissionDefaultInfo('权限申请', '我们需要获取您的相关权限。', Icons.security);
    }

    if (permissions.length == 1) {
      return _getSinglePermissionInfo(permissions.first);
    }

    List<String> names = [];
    for (var p in permissions) {
      if (p == Permission.camera) {
        names.add('相机');
      } else if (p == Permission.microphone) {
        names.add('麦克风');
      } else if (p == Permission.photos || p == Permission.storage) {
        names.add('相册/存储');
      } else if (p == Permission.location ||
          p == Permission.locationWhenInUse ||
          p == Permission.locationAlways) {
        names.add('位置');
      } else if (p == Permission.notification) {
        names.add('通知');
      } else if (p == Permission.contacts) {
        names.add('通讯录');
      }
    }

    // 去重
    names = names.toSet().toList();
    String namesStr = names.join('、');

    String title = '$namesStr权限使用说明';
    String content = '我们需要访问您的$namesStr以支持相关功能。';
    IconData icon = Icons.settings_applications_rounded;

    return _PermissionDefaultInfo(title, content, icon);
  }

  static _PermissionDefaultInfo _getSinglePermissionInfo(
      Permission permission) {
    String title = '权限申请';
    String content = '为了提供更好的服务，我们需要获取您的相关权限。';
    IconData icon = Icons.security;

    if (permission == Permission.camera) {
      title = '相机权限使用说明';
      content = '我们需要访问您的相机以支持拍照、视频通话、扫描二维码等功能。';
      icon = Icons.camera_alt_rounded;
    } else if (permission == Permission.microphone) {
      title = '麦克风权限使用说明';
      content = '我们需要访问您的麦克风以支持发送语音消息、视频通话等功能。';
      icon = Icons.mic_rounded;
    } else if (permission == Permission.photos ||
        permission == Permission.storage) {
      title = '相册/存储权限使用说明';
      content = '我们需要访问您的相册或存储空间以支持发送图片、保存图片/视频等功能。';
      icon = Icons.photo_library_rounded;
    } else if (permission == Permission.location ||
        permission == Permission.locationWhenInUse ||
        permission == Permission.locationAlways) {
      title = '位置权限使用说明';
      content = '我们需要访问您的位置信息以支持发送位置、查找附近的人等功能。';
      icon = Icons.location_on_rounded;
    } else if (permission == Permission.notification) {
      title = '通知权限使用说明';
      content = '我们需要通知权限以确保您能及时收到新消息提醒，不错过重要内容。';
      icon = Icons.notifications_active_rounded;
    } else if (permission == Permission.contacts) {
      title = '通讯录权限使用说明';
      content = '我们需要访问您的通讯录以匹配好友，方便您与朋友联系。';
      icon = Icons.contacts_rounded;
    }

    return _PermissionDefaultInfo(title, content, icon);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.primaryColor;

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      padding: EdgeInsets.fromLTRB(24.w, 16.w, 24.w, 34.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Icon
          if (icon != null)
            Center(
              child: Container(
                width: 64.w,
                height: 64.w,
                decoration: BoxDecoration(
                  color: primaryColor.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 32.w,
                ),
              ),
            ),
          SizedBox(height: 16.w),

          // Title
          Text(
            title,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 12.w),

          // Content
          Text(
            content,
            style: TextStyle(
              fontSize: 14.sp,
              color: const Color(0xFF666666),
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 32.w),

          // Buttons
          Row(
            children: [
              Expanded(
                child: FilledButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  style: FilledButton.styleFrom(
                    padding: EdgeInsets.symmetric(vertical: 12.w),
                    backgroundColor: const Color(0xFFF5F5F5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24.w),
                    ),
                  ),
                  child: Text(
                    '暂不开启',
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: const Color(0xFF999999),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 16.w),
              Expanded(
                child: FilledButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: Text(
                    '立即开启',
                    style: TextStyle(
                      fontSize: 16.sp,
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: MediaQuery.of(context).padding.bottom),
        ],
      ),
    );
  }
}

class _PermissionDefaultInfo {
  final String title;
  final String content;
  final IconData icon;

  _PermissionDefaultInfo(this.title, this.content, this.icon);
}
