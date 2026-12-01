import 'package:material_ui/material_ui.dart';
import 'package:weather_app/core/exports/home_screen_core_exports.dart';
import 'package:weather_app/ui/controllers/city_controller.dart';

class const SuggestionOptions({
  required final CityController cityController,
  required final SearchController controller,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: cityController.getCityModel,
      builder: (context, cities, _) {
        return Column(
          mainAxisSize: .min,
          children: [
            ...cities.map((city) {
              return Padding(
                padding: const .all(5),
                child: GeneralCard(
                  onTap: () {
                    controller.closeView(city.name);
                    cityController..addCityToHistory(city: city)
                      ..addHistoryToSuggestions();
                  },
                  child: Row(
                    mainAxisAlignment: .spaceBetween,
                    children: [
                      Column(
                        spacing: 5,
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            city.name,
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                          Text(
                            "${city.region}, ${city.country}",
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ],   
                      ),
                      IconButton(
                        onPressed: () {
                          cityController.getCityHistory.
                            removeWhere((e) => e.name == city.name);
                          cityController.addHistoryToSuggestions();
                        },
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        );
      },
    );
  }
}