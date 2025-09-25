import 'package:flutter/material.dart';
import 'package:perfect_wedding_planner/core/utils/platform_utils.dart';

class WebHoverCard extends StatefulWidget {
  final Widget child;
  final double elevation;
  final double hoverElevation;
  final Duration animationDuration;
  final Curve curve;
  final VoidCallback? onTap;
  final VoidCallback? onHover;
  final BorderRadius? borderRadius;
  final Color? color;
  final Color? hoverColor;
  
  const WebHoverCard({
    Key? key,
    required this.child,
    this.elevation = 2,
    this.hoverElevation = 8,
    this.animationDuration = const Duration(milliseconds: 200),
    this.curve = Curves.easeInOut,
    this.onTap,
    this.onHover,
    this.borderRadius,
    this.color,
    this.hoverColor,
  }) : super(key: key);

  @override
  State<WebHoverCard> createState() => _WebHoverCardState();
}

class _WebHoverCardState extends State<WebHoverCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _elevationAnimation;
  late Animation<Color?> _colorAnimation;
  
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    
    _elevationAnimation = Tween<double>(
      begin: widget.elevation,
      end: widget.hoverElevation,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: widget.curve,
    ));
    
    if (widget.color != null && widget.hoverColor != null) {
      _colorAnimation = ColorTween(
        begin: widget.color,
        end: widget.hoverColor,
      ).animate(CurvedAnimation(
        parent: _animationController,
        curve: widget.curve,
      ));
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onHover(bool isHovered) {
    if (!PlatformUtils.isWeb) return;
    
    setState(() {
      _isHovered = isHovered;
    });
    
    if (isHovered) {
      _animationController.forward();
      widget.onHover?.call();
    } else {
      _animationController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!PlatformUtils.isWeb) {
      // Return simple card for mobile
      return Card(
        elevation: widget.elevation,
        color: widget.color,
        shape: widget.borderRadius != null
            ? RoundedRectangleBorder(borderRadius: widget.borderRadius!)
            : null,
        child: widget.onTap != null
            ? InkWell(
                onTap: widget.onTap,
                borderRadius: widget.borderRadius,
                child: widget.child,
              )
            : widget.child,
      );
    }
    
    return MouseRegion(
      onEnter: (_) => _onHover(true),
      onExit: (_) => _onHover(false),
      cursor: widget.onTap != null ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Card(
            elevation: _elevationAnimation.value,
            color: _colorAnimation?.value ?? widget.color,
            shape: widget.borderRadius != null
                ? RoundedRectangleBorder(borderRadius: widget.borderRadius!)
                : null,
            child: widget.onTap != null
                ? InkWell(
                    onTap: widget.onTap,
                    borderRadius: widget.borderRadius,
                    child: widget.child,
                  )
                : widget.child,
          );
        },
      ),
    );
  }
}

class WebHoverButton extends StatefulWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? hoverColor;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;
  final Duration animationDuration;
  
  const WebHoverButton({
    Key? key,
    required this.child,
    this.onPressed,
    this.backgroundColor,
    this.hoverColor,
    this.borderRadius,
    this.padding,
    this.animationDuration = const Duration(milliseconds: 200),
  }) : super(key: key);

  @override
  State<WebHoverButton> createState() => _WebHoverButtonState();
}

class _WebHoverButtonState extends State<WebHoverButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Color?> _colorAnimation;
  
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );
    
    _colorAnimation = ColorTween(
      begin: widget.backgroundColor ?? Colors.transparent,
      end: widget.hoverColor ?? Colors.grey.withOpacity(0.1),
    ).animate(_animationController);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!PlatformUtils.isWeb) {
      return InkWell(
        onTap: widget.onPressed,
        borderRadius: widget.borderRadius,
        child: Container(
          padding: widget.padding,
          decoration: BoxDecoration(
            color: widget.backgroundColor,
            borderRadius: widget.borderRadius,
          ),
          child: widget.child,
        ),
      );
    }
    
    return MouseRegion(
      onEnter: (_) {
        setState(() => _isHovered = true);
        _animationController.forward();
      },
      onExit: (_) {
        setState(() => _isHovered = false);
        _animationController.reverse();
      },
      cursor: widget.onPressed != null ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedBuilder(
          animation: _colorAnimation,
          builder: (context, child) {
            return Container(
              padding: widget.padding,
              decoration: BoxDecoration(
                color: _colorAnimation.value,
                borderRadius: widget.borderRadius,
              ),
              child: widget.child,
            );
          },
        ),
      ),
    );
  }
}