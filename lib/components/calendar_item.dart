import 'package:daily_planner_app/components/custom_icons_icons.dart';
import 'package:daily_planner_app/utils/size_config.dart';
import 'package:daily_planner_app/models/calendar.dart';
import 'package:flutter/material.dart';

class CalendarItem extends StatefulWidget {
  final CalendarModel calendar;
  final bool isSelected;
  final ValueChanged<bool>? changeSelected;

  const CalendarItem(
      {super.key,
      required this.calendar,
      required this.isSelected,
      this.changeSelected});

  @override
  State createState() => _CalendarItemState();
}

class _CalendarItemState extends State<CalendarItem> {
  bool isSelected = false;

  @override
  void initState() {
    super.initState();
    isSelected = widget.isSelected;
  }

  @override
  Widget build(BuildContext context) {
    String calendarTitle = widget.calendar.title;
    calendarTitle = calendarTitle.length > 16
        ? '${calendarTitle.substring(0, 16)}...'
        : calendarTitle;

    return InkWell(
      onTap: () {
        setState(() {
          isSelected = !isSelected;
          widget.changeSelected?.call(isSelected);
        });
      },
      child: Container(
        width: SizeConfig.screenWidth * 0.75,
        decoration: BoxDecoration(
            color: Color(widget.calendar.colorInt),
            borderRadius: const BorderRadius.all(Radius.circular(28))),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                constraints: const BoxConstraints(minHeight: 75),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Flexible(
                      flex: 4,
                      child: Text(calendarTitle,
                          style: const TextStyle(
                            color: Colors.white,
                            fontFamily: 'Futura',
                            fontSize: 30,
                          )),
                    ),
                    Flexible(
                      child: isSelected
                          ? const Icon(
                              Icons.check_circle,
                              color: Colors.white,
                              size: 44.0,
                            )
                          : const Icon(CustomIcons.circleThin,
                              color: Colors.white, size: 44.0),
                    )
                  ],
                ),
              ),
              Flexible(
                child: Text(widget.calendar.description,
                    style: const TextStyle(
                      color: Colors.white,
                      fontFamily: 'FuturaLight',
                      fontSize: 24,
                    )),
              )
            ],
          ),
        ),
      ),
    );
  }
}
