import 'package:material_ui/material_ui.dart';
import 'package:weather_app/core/constants/themes/app_colors.dart';
import 'package:weather_app/data/models/hour_by_hour_model.dart';
import 'package:weather_app/ui/widgets/general_card.dart';

const itemExtent = 100.0;

class const OneDayForecastCard({
  required final List<HourByHourModel> hourByHour,
  super.key,
}) extends StatefulWidget {
  @override
  State<OneDayForecastCard> createState() => _OneDayForecastCardState();
}

class _OneDayForecastCardState extends State<OneDayForecastCard> {
  final _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GeneralCard(
      child: Column(
        spacing: 10,
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text("Previsão de 24 horas"),
              TextButton(
                onPressed: _getCurrentHour, 
                child: Text(
                  "Horário Atual", 
                  style: const TextStyle(
                    color: AppColors.whiteBlueish,
                    fontWeight: .bold,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 180,
            child: ListView.builder(
              scrollDirection: .horizontal,
              itemCount: widget.hourByHour.length,
              controller: _controller,
              itemExtent: itemExtent,
              itemBuilder: (context, index) {
                return GeneralCard(
                  padding: .symmetric(vertical: 14),
                  color: Colors.transparent,
                  child: Column(
                    children: [
                      Text("${widget.hourByHour[index].temperature}°"),
                      Divider(color: AppColors.darkBlue.withValues(alpha: .5)),
                      const SizedBox(height: 10),
                      Image.network(
                        widget.hourByHour[index].iconURL,
                        height: 50,
                        errorBuilder: (context, _, _) =>
                          const Icon(Icons.broken_image, size: 30),
                      ),
                      const SizedBox(height: 5),
                      Text(widget.hourByHour[index].hour),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _getCurrentHour() {
    double hour = DateTime.now().hour * itemExtent;

    hour = (_controller.offset > hour) 
      ? (_controller.offset-hour) * -1
      : hour - _controller.offset;

    _controller.animateTo(
      _controller.offset + hour, 
      duration: const Duration(milliseconds: 350), 
      curve: Curves.easeInOut,
    );
  }
}