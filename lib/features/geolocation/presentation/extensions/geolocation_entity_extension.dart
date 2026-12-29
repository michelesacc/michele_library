import '../../../../core/utils/date_utils.dart';
import '../../domain/entities/geolocation_entity.dart';

extension GeolocationEntityFormatting on GeolocationEntity {
  String? get geolocationTime => DateUtils.formatDateTime(timestamp);
}
