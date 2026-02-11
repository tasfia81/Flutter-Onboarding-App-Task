import 'package:flutter/material.dart';

class ReminderTile extends StatelessWidget {
  final String time;
  final String date;
  final bool value;
  final ValueChanged<bool> onChanged;

  const ReminderTile({
    super.key,
    required this.time,
    required this.date,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(89),
        color: Color(0xFF201A43)
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          ///================================= Time ==================================
          Text(
            time,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),

          ///============================== Date + Switch ====================================
          Row(
            children: [
              Text(
                date,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                  fontWeight: FontWeight.w400
                ),
              ),
              const SizedBox(width: 15),

              ///========================== Custom Switch =================================
              Switch(
                value: value,
                onChanged: onChanged,
                activeColor: Colors.white,
                activeTrackColor: Color(0xFF5200FF),
                inactiveThumbColor: Color(0xFF05000F),
                inactiveTrackColor: Colors.white70,
              ),
            ],
          )
        ],
      ),
    );
  }
}
