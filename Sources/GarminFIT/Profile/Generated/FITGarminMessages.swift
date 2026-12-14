import Foundation

extension FITProfile {
    public static let garmin = FITProfile(version: "21.223", lookup: FITGarminMessages.message, enumLookup: FITGarminTypes.table)
}

enum FITGarminMessages {
    static func message(_ number: UInt16) -> FITProfile.Message? {
        switch number {
        case 0: return m_file_id
        case 49: return m_file_creator
        case 162: return m_timestamp_correlation
        case 35: return m_software
        case 106: return m_slave_device
        case 1: return m_capabilities
        case 37: return m_file_capabilities
        case 38: return m_mesg_capabilities
        case 39: return m_field_capabilities
        case 2: return m_device_settings
        case 3: return m_user_profile
        case 4: return m_hrm_profile
        case 5: return m_sdm_profile
        case 6: return m_bike_profile
        case 127: return m_connectivity
        case 159: return m_watchface_settings
        case 188: return m_ohr_settings
        case 216: return m_time_in_zone
        case 7: return m_zones_target
        case 12: return m_sport
        case 8: return m_hr_zone
        case 53: return m_speed_zone
        case 131: return m_cadence_zone
        case 9: return m_power_zone
        case 10: return m_met_zone
        case 13: return m_training_settings
        case 258: return m_dive_settings
        case 262: return m_dive_alarm
        case 393: return m_dive_apnea_alarm
        case 259: return m_dive_gas
        case 15: return m_goal
        case 34: return m_activity
        case 18: return m_session
        case 19: return m_lap
        case 101: return m_length
        case 20: return m_record
        case 21: return m_event
        case 23: return m_device_info
        case 375: return m_device_aux_battery_info
        case 72: return m_training_file
        case 104: return m_battery
        case 128: return m_weather_conditions
        case 129: return m_weather_alert
        case 160: return m_gps_metadata
        case 161: return m_camera_event
        case 164: return m_gyroscope_data
        case 165: return m_accelerometer_data
        case 208: return m_magnetometer_data
        case 209: return m_barometer_data
        case 167: return m_three_d_sensor_calibration
        case 210: return m_one_d_sensor_calibration
        case 169: return m_video_frame
        case 174: return m_obdii_data
        case 177: return m_nmea_sentence
        case 178: return m_aviation_attitude
        case 184: return m_video
        case 185: return m_video_title
        case 186: return m_video_description
        case 187: return m_video_clip
        case 225: return m_set
        case 285: return m_jump
        case 312: return m_split
        case 313: return m_split_summary
        case 317: return m_climb_pro
        case 206: return m_field_description
        case 207: return m_developer_data_id
        case 31: return m_course
        case 32: return m_course_point
        case 148: return m_segment_id
        case 149: return m_segment_leaderboard_entry
        case 150: return m_segment_point
        case 142: return m_segment_lap
        case 151: return m_segment_file
        case 26: return m_workout
        case 158: return m_workout_session
        case 27: return m_workout_step
        case 264: return m_exercise_title
        case 28: return m_schedule
        case 33: return m_totals
        case 30: return m_weight_scale
        case 51: return m_blood_pressure
        case 103: return m_monitoring_info
        case 55: return m_monitoring
        case 211: return m_monitoring_hr_data
        case 269: return m_spo2_data
        case 132: return m_hr
        case 227: return m_stress_level
        case 229: return m_max_met_data
        case 314: return m_hsa_body_battery_data
        case 315: return m_hsa_event
        case 302: return m_hsa_accelerometer_data
        case 376: return m_hsa_gyroscope_data
        case 304: return m_hsa_step_data
        case 305: return m_hsa_spo2_data
        case 306: return m_hsa_stress_data
        case 307: return m_hsa_respiration_data
        case 308: return m_hsa_heart_rate_data
        case 389: return m_hsa_configuration_data
        case 409: return m_hsa_wrist_temperature_data
        case 145: return m_memo_glob
        case 275: return m_sleep_level
        case 82: return m_ant_channel_id
        case 80: return m_ant_rx
        case 81: return m_ant_tx
        case 200: return m_exd_screen_configuration
        case 201: return m_exd_data_field_configuration
        case 202: return m_exd_data_concept_configuration
        case 268: return m_dive_summary
        case 289: return m_aad_accel_features
        case 78: return m_hrv
        case 290: return m_beat_intervals
        case 370: return m_hrv_status_summary
        case 371: return m_hrv_value
        case 372: return m_raw_bbi
        case 297: return m_respiration_rate
        case 387: return m_chrono_shot_session
        case 388: return m_chrono_shot_data
        case 319: return m_tank_update
        case 323: return m_tank_summary
        case 346: return m_sleep_assessment
        case 470: return m_sleep_disruption_severity_period
        case 471: return m_sleep_disruption_overnight_severity
        case 412: return m_nap_event
        case 364: return m_tsb_sonar_message_event
        case 365: return m_tsb_settings
        case 366: return m_tsb_diver_config
        case 398: return m_skin_temp_overnight
        default: return nil
        }
    }

    static let m_file_id = FITProfile.Message(0, "file_id", [
        FITProfile.Field(0, "type", .enumeration(FITGarminTypes.t_file)),
        FITProfile.Field(1, "manufacturer", .enumeration(FITGarminTypes.t_manufacturer)),
        FITProfile.Field(2, "product", .base(.uint16), subfields: [
            FITProfile.Subfield("favero_product", .enumeration(FITGarminTypes.t_favero_product), references: [FITProfile.Reference(1, 263)]),
            FITProfile.Subfield("garmin_product", .enumeration(FITGarminTypes.t_garmin_product), references: [FITProfile.Reference(1, 1), FITProfile.Reference(1, 15), FITProfile.Reference(1, 13), FITProfile.Reference(1, 89)]),
        ]),
        FITProfile.Field(3, "serial_number", .base(.uint32z)),
        FITProfile.Field(4, "time_created", .dateTime),
        FITProfile.Field(5, "number", .base(.uint16)),
        FITProfile.Field(8, "product_name", .base(.string)),
    ])

    static let m_file_creator = FITProfile.Message(49, "file_creator", [
        FITProfile.Field(0, "software_version", .base(.uint16)),
        FITProfile.Field(1, "hardware_version", .base(.uint8)),
    ])

    static let m_timestamp_correlation = FITProfile.Message(162, "timestamp_correlation", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "fractional_timestamp", .base(.uint16), scale: 32768, units: "s"),
        FITProfile.Field(1, "system_timestamp", .dateTime, units: "s"),
        FITProfile.Field(2, "fractional_system_timestamp", .base(.uint16), scale: 32768, units: "s"),
        FITProfile.Field(3, "local_timestamp", .localDateTime, units: "s"),
        FITProfile.Field(4, "timestamp_ms", .base(.uint16), units: "ms"),
        FITProfile.Field(5, "system_timestamp_ms", .base(.uint16), units: "ms"),
    ])

    static let m_software = FITProfile.Message(35, "software", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(3, "version", .base(.uint16), scale: 100),
        FITProfile.Field(5, "part_number", .base(.string)),
    ])

    static let m_slave_device = FITProfile.Message(106, "slave_device", [
        FITProfile.Field(0, "manufacturer", .enumeration(FITGarminTypes.t_manufacturer)),
        FITProfile.Field(1, "product", .base(.uint16), subfields: [
            FITProfile.Subfield("favero_product", .enumeration(FITGarminTypes.t_favero_product), references: [FITProfile.Reference(0, 263)]),
            FITProfile.Subfield("garmin_product", .enumeration(FITGarminTypes.t_garmin_product), references: [FITProfile.Reference(0, 1), FITProfile.Reference(0, 15), FITProfile.Reference(0, 13), FITProfile.Reference(0, 89)]),
        ]),
    ])

    static let m_capabilities = FITProfile.Message(1, "capabilities", [
        FITProfile.Field(0, "languages", .base(.uint8z), array: true),
        FITProfile.Field(1, "sports", .base(.uint8z), array: true),
        FITProfile.Field(21, "workouts_supported", .base(.uint32z)),
        FITProfile.Field(23, "connectivity_supported", .base(.uint32z)),
    ])

    static let m_file_capabilities = FITProfile.Message(37, "file_capabilities", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(0, "type", .enumeration(FITGarminTypes.t_file)),
        FITProfile.Field(1, "flags", .base(.uint8z)),
        FITProfile.Field(2, "directory", .base(.string)),
        FITProfile.Field(3, "max_count", .base(.uint16)),
        FITProfile.Field(4, "max_size", .base(.uint32), units: "bytes"),
    ])

    static let m_mesg_capabilities = FITProfile.Message(38, "mesg_capabilities", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(0, "file", .enumeration(FITGarminTypes.t_file)),
        FITProfile.Field(1, "mesg_num", .enumeration(FITGarminTypes.t_mesg_num)),
        FITProfile.Field(2, "count_type", .enumeration(FITGarminTypes.t_mesg_count)),
        FITProfile.Field(3, "count", .base(.uint16), subfields: [
            FITProfile.Subfield("num_per_file", .base(.uint16), references: [FITProfile.Reference(2, 0)]),
            FITProfile.Subfield("max_per_file", .base(.uint16), references: [FITProfile.Reference(2, 1)]),
            FITProfile.Subfield("max_per_file_type", .base(.uint16), references: [FITProfile.Reference(2, 2)]),
        ]),
    ])

    static let m_field_capabilities = FITProfile.Message(39, "field_capabilities", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(0, "file", .enumeration(FITGarminTypes.t_file)),
        FITProfile.Field(1, "mesg_num", .enumeration(FITGarminTypes.t_mesg_num)),
        FITProfile.Field(2, "field_num", .base(.uint8)),
        FITProfile.Field(3, "count", .base(.uint16)),
    ])

    static let m_device_settings = FITProfile.Message(2, "device_settings", [
        FITProfile.Field(0, "active_time_zone", .base(.uint8)),
        FITProfile.Field(1, "utc_offset", .base(.uint32)),
        FITProfile.Field(2, "time_offset", .base(.uint32), array: true, units: "s"),
        FITProfile.Field(4, "time_mode", .enumeration(FITGarminTypes.t_time_mode), array: true),
        FITProfile.Field(5, "time_zone_offset", .base(.sint8), array: true, scale: 4, units: "hr"),
        FITProfile.Field(12, "backlight_mode", .enumeration(FITGarminTypes.t_backlight_mode)),
        FITProfile.Field(36, "activity_tracker_enabled", .bool),
        FITProfile.Field(39, "clock_time", .dateTime),
        FITProfile.Field(40, "pages_enabled", .base(.uint16), array: true),
        FITProfile.Field(46, "move_alert_enabled", .bool),
        FITProfile.Field(47, "date_mode", .enumeration(FITGarminTypes.t_date_mode)),
        FITProfile.Field(55, "display_orientation", .enumeration(FITGarminTypes.t_display_orientation)),
        FITProfile.Field(56, "mounting_side", .enumeration(FITGarminTypes.t_side)),
        FITProfile.Field(57, "default_page", .base(.uint16), array: true),
        FITProfile.Field(58, "autosync_min_steps", .base(.uint16), units: "steps"),
        FITProfile.Field(59, "autosync_min_time", .base(.uint16), units: "minutes"),
        FITProfile.Field(80, "lactate_threshold_autodetect_enabled", .bool),
        FITProfile.Field(86, "ble_auto_upload_enabled", .bool),
        FITProfile.Field(89, "auto_sync_frequency", .enumeration(FITGarminTypes.t_auto_sync_frequency)),
        FITProfile.Field(90, "auto_activity_detect", .base(.uint32)),
        FITProfile.Field(94, "number_of_screens", .base(.uint8)),
        FITProfile.Field(95, "smart_notification_display_orientation", .enumeration(FITGarminTypes.t_display_orientation)),
        FITProfile.Field(134, "tap_interface", .enumeration(FITGarminTypes.t_switch)),
        FITProfile.Field(174, "tap_sensitivity", .enumeration(FITGarminTypes.t_tap_sensitivity)),
    ])

    static let m_user_profile = FITProfile.Message(3, "user_profile", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(0, "friendly_name", .base(.string)),
        FITProfile.Field(1, "gender", .enumeration(FITGarminTypes.t_gender)),
        FITProfile.Field(2, "age", .base(.uint8), units: "years"),
        FITProfile.Field(3, "height", .base(.uint8), scale: 100, units: "m"),
        FITProfile.Field(4, "weight", .base(.uint16), scale: 10, units: "kg"),
        FITProfile.Field(5, "language", .enumeration(FITGarminTypes.t_language)),
        FITProfile.Field(6, "elev_setting", .enumeration(FITGarminTypes.t_display_measure)),
        FITProfile.Field(7, "weight_setting", .enumeration(FITGarminTypes.t_display_measure)),
        FITProfile.Field(8, "resting_heart_rate", .base(.uint8), units: "bpm"),
        FITProfile.Field(9, "default_max_running_heart_rate", .base(.uint8), units: "bpm"),
        FITProfile.Field(10, "default_max_biking_heart_rate", .base(.uint8), units: "bpm"),
        FITProfile.Field(11, "default_max_heart_rate", .base(.uint8), units: "bpm"),
        FITProfile.Field(12, "hr_setting", .enumeration(FITGarminTypes.t_display_heart)),
        FITProfile.Field(13, "speed_setting", .enumeration(FITGarminTypes.t_display_measure)),
        FITProfile.Field(14, "dist_setting", .enumeration(FITGarminTypes.t_display_measure)),
        FITProfile.Field(16, "power_setting", .enumeration(FITGarminTypes.t_display_power)),
        FITProfile.Field(17, "activity_class", .enumeration(FITGarminTypes.t_activity_class)),
        FITProfile.Field(18, "position_setting", .enumeration(FITGarminTypes.t_display_position)),
        FITProfile.Field(21, "temperature_setting", .enumeration(FITGarminTypes.t_display_measure)),
        FITProfile.Field(22, "local_id", .base(.uint16)),
        FITProfile.Field(23, "global_id", .base(.byte), array: true),
        FITProfile.Field(28, "wake_time", .base(.uint32)),
        FITProfile.Field(29, "sleep_time", .base(.uint32)),
        FITProfile.Field(30, "height_setting", .enumeration(FITGarminTypes.t_display_measure)),
        FITProfile.Field(31, "user_running_step_length", .base(.uint16), scale: 1000, units: "m"),
        FITProfile.Field(32, "user_walking_step_length", .base(.uint16), scale: 1000, units: "m"),
        FITProfile.Field(47, "depth_setting", .enumeration(FITGarminTypes.t_display_measure)),
        FITProfile.Field(49, "dive_count", .base(.uint32)),
    ])

    static let m_hrm_profile = FITProfile.Message(4, "hrm_profile", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(0, "enabled", .bool),
        FITProfile.Field(1, "hrm_ant_id", .base(.uint16z)),
        FITProfile.Field(2, "log_hrv", .bool),
        FITProfile.Field(3, "hrm_ant_id_trans_type", .base(.uint8z)),
    ])

    static let m_sdm_profile = FITProfile.Message(5, "sdm_profile", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(0, "enabled", .bool),
        FITProfile.Field(1, "sdm_ant_id", .base(.uint16z)),
        FITProfile.Field(2, "sdm_cal_factor", .base(.uint16), scale: 10, units: "%"),
        FITProfile.Field(3, "odometer", .base(.uint32), scale: 100, units: "m"),
        FITProfile.Field(4, "speed_source", .bool),
        FITProfile.Field(5, "sdm_ant_id_trans_type", .base(.uint8z)),
        FITProfile.Field(7, "odometer_rollover", .base(.uint8)),
    ])

    static let m_bike_profile = FITProfile.Message(6, "bike_profile", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(0, "name", .base(.string)),
        FITProfile.Field(1, "sport", .enumeration(FITGarminTypes.t_sport)),
        FITProfile.Field(2, "sub_sport", .enumeration(FITGarminTypes.t_sub_sport)),
        FITProfile.Field(3, "odometer", .base(.uint32), scale: 100, units: "m"),
        FITProfile.Field(4, "bike_spd_ant_id", .base(.uint16z)),
        FITProfile.Field(5, "bike_cad_ant_id", .base(.uint16z)),
        FITProfile.Field(6, "bike_spdcad_ant_id", .base(.uint16z)),
        FITProfile.Field(7, "bike_power_ant_id", .base(.uint16z)),
        FITProfile.Field(8, "custom_wheelsize", .base(.uint16), scale: 1000, units: "m"),
        FITProfile.Field(9, "auto_wheelsize", .base(.uint16), scale: 1000, units: "m"),
        FITProfile.Field(10, "bike_weight", .base(.uint16), scale: 10, units: "kg"),
        FITProfile.Field(11, "power_cal_factor", .base(.uint16), scale: 10, units: "%"),
        FITProfile.Field(12, "auto_wheel_cal", .bool),
        FITProfile.Field(13, "auto_power_zero", .bool),
        FITProfile.Field(14, "id", .base(.uint8)),
        FITProfile.Field(15, "spd_enabled", .bool),
        FITProfile.Field(16, "cad_enabled", .bool),
        FITProfile.Field(17, "spdcad_enabled", .bool),
        FITProfile.Field(18, "power_enabled", .bool),
        FITProfile.Field(19, "crank_length", .base(.uint8), scale: 2, offset: -110, units: "mm"),
        FITProfile.Field(20, "enabled", .bool),
        FITProfile.Field(21, "bike_spd_ant_id_trans_type", .base(.uint8z)),
        FITProfile.Field(22, "bike_cad_ant_id_trans_type", .base(.uint8z)),
        FITProfile.Field(23, "bike_spdcad_ant_id_trans_type", .base(.uint8z)),
        FITProfile.Field(24, "bike_power_ant_id_trans_type", .base(.uint8z)),
        FITProfile.Field(37, "odometer_rollover", .base(.uint8)),
        FITProfile.Field(38, "front_gear_num", .base(.uint8z)),
        FITProfile.Field(39, "front_gear", .base(.uint8z), array: true),
        FITProfile.Field(40, "rear_gear_num", .base(.uint8z)),
        FITProfile.Field(41, "rear_gear", .base(.uint8z), array: true),
        FITProfile.Field(44, "shimano_di2_enabled", .bool),
    ])

    static let m_connectivity = FITProfile.Message(127, "connectivity", [
        FITProfile.Field(0, "bluetooth_enabled", .bool),
        FITProfile.Field(1, "bluetooth_le_enabled", .bool),
        FITProfile.Field(2, "ant_enabled", .bool),
        FITProfile.Field(3, "name", .base(.string)),
        FITProfile.Field(4, "live_tracking_enabled", .bool),
        FITProfile.Field(5, "weather_conditions_enabled", .bool),
        FITProfile.Field(6, "weather_alerts_enabled", .bool),
        FITProfile.Field(7, "auto_activity_upload_enabled", .bool),
        FITProfile.Field(8, "course_download_enabled", .bool),
        FITProfile.Field(9, "workout_download_enabled", .bool),
        FITProfile.Field(10, "gps_ephemeris_download_enabled", .bool),
        FITProfile.Field(11, "incident_detection_enabled", .bool),
        FITProfile.Field(12, "grouptrack_enabled", .bool),
    ])

    static let m_watchface_settings = FITProfile.Message(159, "watchface_settings", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(0, "mode", .enumeration(FITGarminTypes.t_watchface_mode)),
        FITProfile.Field(1, "layout", .base(.byte), subfields: [
            FITProfile.Subfield("digital_layout", .enumeration(FITGarminTypes.t_digital_watchface_layout), references: [FITProfile.Reference(0, 0)]),
            FITProfile.Subfield("analog_layout", .enumeration(FITGarminTypes.t_analog_watchface_layout), references: [FITProfile.Reference(0, 1)]),
        ]),
    ])

    static let m_ohr_settings = FITProfile.Message(188, "ohr_settings", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "enabled", .enumeration(FITGarminTypes.t_switch)),
    ])

    static let m_time_in_zone = FITProfile.Message(216, "time_in_zone", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "reference_mesg", .enumeration(FITGarminTypes.t_mesg_num)),
        FITProfile.Field(1, "reference_index", .base(.uint16)),
        FITProfile.Field(2, "time_in_hr_zone", .base(.uint32), array: true, scale: 1000, units: "s"),
        FITProfile.Field(3, "time_in_speed_zone", .base(.uint32), array: true, scale: 1000, units: "s"),
        FITProfile.Field(4, "time_in_cadence_zone", .base(.uint32), array: true, scale: 1000, units: "s"),
        FITProfile.Field(5, "time_in_power_zone", .base(.uint32), array: true, scale: 1000, units: "s"),
        FITProfile.Field(6, "hr_zone_high_boundary", .base(.uint8), array: true, units: "bpm"),
        FITProfile.Field(7, "speed_zone_high_boundary", .base(.uint16), array: true, scale: 1000, units: "m/s"),
        FITProfile.Field(8, "cadence_zone_high_bondary", .base(.uint8), array: true, units: "rpm"),
        FITProfile.Field(9, "power_zone_high_boundary", .base(.uint16), array: true, units: "watts"),
        FITProfile.Field(10, "hr_calc_type", .enumeration(FITGarminTypes.t_hr_zone_calc)),
        FITProfile.Field(11, "max_heart_rate", .base(.uint8)),
        FITProfile.Field(12, "resting_heart_rate", .base(.uint8)),
        FITProfile.Field(13, "threshold_heart_rate", .base(.uint8)),
        FITProfile.Field(14, "pwr_calc_type", .enumeration(FITGarminTypes.t_pwr_zone_calc)),
        FITProfile.Field(15, "functional_threshold_power", .base(.uint16)),
    ])

    static let m_zones_target = FITProfile.Message(7, "zones_target", [
        FITProfile.Field(1, "max_heart_rate", .base(.uint8)),
        FITProfile.Field(2, "threshold_heart_rate", .base(.uint8)),
        FITProfile.Field(3, "functional_threshold_power", .base(.uint16)),
        FITProfile.Field(5, "hr_calc_type", .enumeration(FITGarminTypes.t_hr_zone_calc)),
        FITProfile.Field(7, "pwr_calc_type", .enumeration(FITGarminTypes.t_pwr_zone_calc)),
    ])

    static let m_sport = FITProfile.Message(12, "sport", [
        FITProfile.Field(0, "sport", .enumeration(FITGarminTypes.t_sport)),
        FITProfile.Field(1, "sub_sport", .enumeration(FITGarminTypes.t_sub_sport)),
        FITProfile.Field(3, "name", .base(.string)),
    ])

    static let m_hr_zone = FITProfile.Message(8, "hr_zone", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(1, "high_bpm", .base(.uint8), units: "bpm"),
        FITProfile.Field(2, "name", .base(.string)),
    ])

    static let m_speed_zone = FITProfile.Message(53, "speed_zone", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(0, "high_value", .base(.uint16), scale: 1000, units: "m/s"),
        FITProfile.Field(1, "name", .base(.string)),
    ])

    static let m_cadence_zone = FITProfile.Message(131, "cadence_zone", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(0, "high_value", .base(.uint8), units: "rpm"),
        FITProfile.Field(1, "name", .base(.string)),
    ])

    static let m_power_zone = FITProfile.Message(9, "power_zone", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(1, "high_value", .base(.uint16), units: "watts"),
        FITProfile.Field(2, "name", .base(.string)),
    ])

    static let m_met_zone = FITProfile.Message(10, "met_zone", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(1, "high_bpm", .base(.uint8)),
        FITProfile.Field(2, "calories", .base(.uint16), scale: 10, units: "kcal / min"),
        FITProfile.Field(3, "fat_calories", .base(.uint8), scale: 10, units: "kcal / min"),
    ])

    static let m_training_settings = FITProfile.Message(13, "training_settings", [
        FITProfile.Field(31, "target_distance", .base(.uint32), scale: 100, units: "m"),
        FITProfile.Field(32, "target_speed", .base(.uint16), scale: 1000, units: "m/s"),
        FITProfile.Field(33, "target_time", .base(.uint32), units: "s"),
        FITProfile.Field(153, "precise_target_speed", .base(.uint32), scale: 1000000, units: "m/s"),
    ])

    static let m_dive_settings = FITProfile.Message(258, "dive_settings", [
        FITProfile.Field(253, "timestamp", .dateTime),
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(0, "name", .base(.string)),
        FITProfile.Field(1, "model", .enumeration(FITGarminTypes.t_tissue_model_type)),
        FITProfile.Field(2, "gf_low", .base(.uint8), units: "percent"),
        FITProfile.Field(3, "gf_high", .base(.uint8), units: "percent"),
        FITProfile.Field(4, "water_type", .enumeration(FITGarminTypes.t_water_type)),
        FITProfile.Field(5, "water_density", .base(.float32), units: "kg/m^3"),
        FITProfile.Field(6, "po2_warn", .base(.uint8), scale: 100, units: "percent"),
        FITProfile.Field(7, "po2_critical", .base(.uint8), scale: 100, units: "percent"),
        FITProfile.Field(8, "po2_deco", .base(.uint8), scale: 100, units: "percent"),
        FITProfile.Field(9, "safety_stop_enabled", .bool),
        FITProfile.Field(10, "bottom_depth", .base(.float32)),
        FITProfile.Field(11, "bottom_time", .base(.uint32)),
        FITProfile.Field(12, "apnea_countdown_enabled", .bool),
        FITProfile.Field(13, "apnea_countdown_time", .base(.uint32)),
        FITProfile.Field(14, "backlight_mode", .enumeration(FITGarminTypes.t_dive_backlight_mode)),
        FITProfile.Field(15, "backlight_brightness", .base(.uint8)),
        FITProfile.Field(16, "backlight_timeout", .enumeration(FITGarminTypes.t_backlight_timeout)),
        FITProfile.Field(17, "repeat_dive_interval", .base(.uint16), units: "s"),
        FITProfile.Field(18, "safety_stop_time", .base(.uint16), units: "s"),
        FITProfile.Field(19, "heart_rate_source_type", .enumeration(FITGarminTypes.t_source_type)),
        FITProfile.Field(20, "heart_rate_source", .base(.uint8), subfields: [
            FITProfile.Subfield("heart_rate_antplus_device_type", .enumeration(FITGarminTypes.t_antplus_device_type), references: [FITProfile.Reference(19, 1)]),
            FITProfile.Subfield("heart_rate_local_device_type", .enumeration(FITGarminTypes.t_local_device_type), references: [FITProfile.Reference(19, 5)]),
        ]),
        FITProfile.Field(21, "travel_gas", .base(.uint16)),
        FITProfile.Field(22, "ccr_low_setpoint_switch_mode", .enumeration(FITGarminTypes.t_ccr_setpoint_switch_mode)),
        FITProfile.Field(23, "ccr_low_setpoint", .base(.uint8), scale: 100, units: "percent"),
        FITProfile.Field(24, "ccr_low_setpoint_depth", .base(.uint32), scale: 1000, units: "m"),
        FITProfile.Field(25, "ccr_high_setpoint_switch_mode", .enumeration(FITGarminTypes.t_ccr_setpoint_switch_mode)),
        FITProfile.Field(26, "ccr_high_setpoint", .base(.uint8), scale: 100, units: "percent"),
        FITProfile.Field(27, "ccr_high_setpoint_depth", .base(.uint32), scale: 1000, units: "m"),
        FITProfile.Field(29, "gas_consumption_display", .enumeration(FITGarminTypes.t_gas_consumption_rate_type)),
        FITProfile.Field(30, "up_key_enabled", .bool),
        FITProfile.Field(35, "dive_sounds", .enumeration(FITGarminTypes.t_tone)),
        FITProfile.Field(36, "last_stop_multiple", .base(.uint8), scale: 10),
        FITProfile.Field(37, "no_fly_time_mode", .enumeration(FITGarminTypes.t_no_fly_time_mode)),
    ])

    static let m_dive_alarm = FITProfile.Message(262, "dive_alarm", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(0, "depth", .base(.uint32), scale: 1000, units: "m"),
        FITProfile.Field(1, "time", .base(.sint32), units: "s"),
        FITProfile.Field(2, "enabled", .bool),
        FITProfile.Field(3, "alarm_type", .enumeration(FITGarminTypes.t_dive_alarm_type)),
        FITProfile.Field(4, "sound", .enumeration(FITGarminTypes.t_tone)),
        FITProfile.Field(5, "dive_types", .enumeration(FITGarminTypes.t_sub_sport), array: true),
        FITProfile.Field(6, "id", .base(.uint32)),
        FITProfile.Field(7, "popup_enabled", .bool),
        FITProfile.Field(8, "trigger_on_descent", .bool),
        FITProfile.Field(9, "trigger_on_ascent", .bool),
        FITProfile.Field(10, "repeating", .bool),
        FITProfile.Field(11, "speed", .base(.sint32), scale: 1000, units: "mps"),
    ])

    static let m_dive_apnea_alarm = FITProfile.Message(393, "dive_apnea_alarm", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(0, "depth", .base(.uint32), scale: 1000, units: "m"),
        FITProfile.Field(1, "time", .base(.sint32), units: "s"),
        FITProfile.Field(2, "enabled", .bool),
        FITProfile.Field(3, "alarm_type", .enumeration(FITGarminTypes.t_dive_alarm_type)),
        FITProfile.Field(4, "sound", .enumeration(FITGarminTypes.t_tone)),
        FITProfile.Field(5, "dive_types", .enumeration(FITGarminTypes.t_sub_sport), array: true),
        FITProfile.Field(6, "id", .base(.uint32)),
        FITProfile.Field(7, "popup_enabled", .bool),
        FITProfile.Field(8, "trigger_on_descent", .bool),
        FITProfile.Field(9, "trigger_on_ascent", .bool),
        FITProfile.Field(10, "repeating", .bool),
        FITProfile.Field(11, "speed", .base(.sint32), scale: 1000, units: "mps"),
    ])

    static let m_dive_gas = FITProfile.Message(259, "dive_gas", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(0, "helium_content", .base(.uint8), units: "percent"),
        FITProfile.Field(1, "oxygen_content", .base(.uint8), units: "percent"),
        FITProfile.Field(2, "status", .enumeration(FITGarminTypes.t_dive_gas_status)),
        FITProfile.Field(3, "mode", .enumeration(FITGarminTypes.t_dive_gas_mode)),
    ])

    static let m_goal = FITProfile.Message(15, "goal", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(0, "sport", .enumeration(FITGarminTypes.t_sport)),
        FITProfile.Field(1, "sub_sport", .enumeration(FITGarminTypes.t_sub_sport)),
        FITProfile.Field(2, "start_date", .dateTime),
        FITProfile.Field(3, "end_date", .dateTime),
        FITProfile.Field(4, "type", .enumeration(FITGarminTypes.t_goal)),
        FITProfile.Field(5, "value", .base(.uint32)),
        FITProfile.Field(6, "repeat", .bool),
        FITProfile.Field(7, "target_value", .base(.uint32)),
        FITProfile.Field(8, "recurrence", .enumeration(FITGarminTypes.t_goal_recurrence)),
        FITProfile.Field(9, "recurrence_value", .base(.uint16)),
        FITProfile.Field(10, "enabled", .bool),
        FITProfile.Field(11, "source", .enumeration(FITGarminTypes.t_goal_source)),
    ])

    static let m_activity = FITProfile.Message(34, "activity", [
        FITProfile.Field(253, "timestamp", .dateTime),
        FITProfile.Field(0, "total_timer_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(1, "num_sessions", .base(.uint16)),
        FITProfile.Field(2, "type", .enumeration(FITGarminTypes.t_activity)),
        FITProfile.Field(3, "event", .enumeration(FITGarminTypes.t_event)),
        FITProfile.Field(4, "event_type", .enumeration(FITGarminTypes.t_event_type)),
        FITProfile.Field(5, "local_timestamp", .localDateTime),
        FITProfile.Field(6, "event_group", .base(.uint8)),
    ])

    static let m_session = FITProfile.Message(18, "session", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "event", .enumeration(FITGarminTypes.t_event)),
        FITProfile.Field(1, "event_type", .enumeration(FITGarminTypes.t_event_type)),
        FITProfile.Field(2, "start_time", .dateTime),
        FITProfile.Field(3, "start_position_lat", .base(.sint32), units: "semicircles"),
        FITProfile.Field(4, "start_position_long", .base(.sint32), units: "semicircles"),
        FITProfile.Field(5, "sport", .enumeration(FITGarminTypes.t_sport)),
        FITProfile.Field(6, "sub_sport", .enumeration(FITGarminTypes.t_sub_sport)),
        FITProfile.Field(7, "total_elapsed_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(8, "total_timer_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(9, "total_distance", .base(.uint32), scale: 100, units: "m"),
        FITProfile.Field(10, "total_cycles", .base(.uint32), units: "cycles", subfields: [
            FITProfile.Subfield("total_reps", .base(.uint32), units: "reps", references: [FITProfile.Reference(6, 20), FITProfile.Reference(5, 62), FITProfile.Reference(6, 147)]),
            FITProfile.Subfield("total_strides", .base(.uint32), units: "strides", references: [FITProfile.Reference(5, 1), FITProfile.Reference(5, 11)]),
            FITProfile.Subfield("total_strokes", .base(.uint32), units: "strokes", references: [FITProfile.Reference(5, 2), FITProfile.Reference(5, 5), FITProfile.Reference(5, 15), FITProfile.Reference(5, 37)]),
            FITProfile.Subfield("total_pushes", .base(.uint32), units: "pushes", references: [FITProfile.Reference(5, 66), FITProfile.Reference(5, 65)]),
        ]),
        FITProfile.Field(11, "total_calories", .base(.uint16), units: "kcal"),
        FITProfile.Field(13, "total_fat_calories", .base(.uint16), units: "kcal"),
        FITProfile.Field(14, "avg_speed", .base(.uint16), scale: 1000, units: "m/s", components: [FITProfile.Component(124, bits: 16, scale: 1000, units: "m/s")]),
        FITProfile.Field(15, "max_speed", .base(.uint16), scale: 1000, units: "m/s", components: [FITProfile.Component(125, bits: 16, scale: 1000, units: "m/s")]),
        FITProfile.Field(16, "avg_heart_rate", .base(.uint8), units: "bpm"),
        FITProfile.Field(17, "max_heart_rate", .base(.uint8), units: "bpm"),
        FITProfile.Field(18, "avg_cadence", .base(.uint8), units: "rpm", subfields: [
            FITProfile.Subfield("avg_running_cadence", .base(.uint8), units: "strides/min", references: [FITProfile.Reference(5, 1)]),
            FITProfile.Subfield("avg_swimming_cadence", .base(.uint8), units: "strokes/min", references: [FITProfile.Reference(5, 5)]),
            FITProfile.Subfield("avg_paddlesport_cadence", .base(.uint8), units: "strokes/min", references: [FITProfile.Reference(5, 15), FITProfile.Reference(5, 37)]),
            FITProfile.Subfield("avg_push_cadence", .base(.uint8), units: "pushes/min", references: [FITProfile.Reference(5, 66), FITProfile.Reference(5, 65)]),
        ]),
        FITProfile.Field(19, "max_cadence", .base(.uint8), units: "rpm", subfields: [
            FITProfile.Subfield("max_running_cadence", .base(.uint8), units: "strides/min", references: [FITProfile.Reference(5, 1)]),
            FITProfile.Subfield("max_swimming_cadence", .base(.uint8), units: "strokes/min", references: [FITProfile.Reference(5, 5)]),
            FITProfile.Subfield("max_paddlesport_cadence", .base(.uint8), units: "strokes/min", references: [FITProfile.Reference(5, 15), FITProfile.Reference(5, 37)]),
            FITProfile.Subfield("max_push_cadence", .base(.uint8), units: "pushes/min", references: [FITProfile.Reference(5, 66), FITProfile.Reference(5, 65)]),
        ]),
        FITProfile.Field(20, "avg_power", .base(.uint16), units: "watts"),
        FITProfile.Field(21, "max_power", .base(.uint16), units: "watts"),
        FITProfile.Field(22, "total_ascent", .base(.uint16), units: "m"),
        FITProfile.Field(23, "total_descent", .base(.uint16), units: "m"),
        FITProfile.Field(24, "total_training_effect", .base(.uint8), scale: 10),
        FITProfile.Field(25, "first_lap_index", .base(.uint16)),
        FITProfile.Field(26, "num_laps", .base(.uint16)),
        FITProfile.Field(27, "event_group", .base(.uint8)),
        FITProfile.Field(28, "trigger", .enumeration(FITGarminTypes.t_session_trigger)),
        FITProfile.Field(29, "nec_lat", .base(.sint32), units: "semicircles"),
        FITProfile.Field(30, "nec_long", .base(.sint32), units: "semicircles"),
        FITProfile.Field(31, "swc_lat", .base(.sint32), units: "semicircles"),
        FITProfile.Field(32, "swc_long", .base(.sint32), units: "semicircles"),
        FITProfile.Field(33, "num_lengths", .base(.uint16), units: "lengths"),
        FITProfile.Field(34, "normalized_power", .base(.uint16), units: "watts"),
        FITProfile.Field(35, "training_stress_score", .base(.uint16), scale: 10, units: "tss"),
        FITProfile.Field(36, "intensity_factor", .base(.uint16), scale: 1000, units: "if"),
        FITProfile.Field(37, "left_right_balance", .base(.uint16)),
        FITProfile.Field(38, "end_position_lat", .base(.sint32), units: "semicircles"),
        FITProfile.Field(39, "end_position_long", .base(.sint32), units: "semicircles"),
        FITProfile.Field(41, "avg_stroke_count", .base(.uint32), scale: 10, units: "strokes/lap"),
        FITProfile.Field(42, "avg_stroke_distance", .base(.uint16), scale: 100, units: "m"),
        FITProfile.Field(43, "swim_stroke", .enumeration(FITGarminTypes.t_swim_stroke), units: "swim_stroke"),
        FITProfile.Field(44, "pool_length", .base(.uint16), scale: 100, units: "m"),
        FITProfile.Field(45, "threshold_power", .base(.uint16), units: "watts"),
        FITProfile.Field(46, "pool_length_unit", .enumeration(FITGarminTypes.t_display_measure)),
        FITProfile.Field(47, "num_active_lengths", .base(.uint16), units: "lengths"),
        FITProfile.Field(48, "total_work", .base(.uint32), units: "J"),
        FITProfile.Field(49, "avg_altitude", .base(.uint16), scale: 5, offset: 500, units: "m", components: [FITProfile.Component(126, bits: 16, scale: 5, offset: 500, units: "m")]),
        FITProfile.Field(50, "max_altitude", .base(.uint16), scale: 5, offset: 500, units: "m", components: [FITProfile.Component(128, bits: 16, scale: 5, offset: 500, units: "m")]),
        FITProfile.Field(51, "gps_accuracy", .base(.uint8), units: "m"),
        FITProfile.Field(52, "avg_grade", .base(.sint16), scale: 100, units: "%"),
        FITProfile.Field(53, "avg_pos_grade", .base(.sint16), scale: 100, units: "%"),
        FITProfile.Field(54, "avg_neg_grade", .base(.sint16), scale: 100, units: "%"),
        FITProfile.Field(55, "max_pos_grade", .base(.sint16), scale: 100, units: "%"),
        FITProfile.Field(56, "max_neg_grade", .base(.sint16), scale: 100, units: "%"),
        FITProfile.Field(57, "avg_temperature", .base(.sint8), units: "C"),
        FITProfile.Field(58, "max_temperature", .base(.sint8), units: "C"),
        FITProfile.Field(59, "total_moving_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(60, "avg_pos_vertical_speed", .base(.sint16), scale: 1000, units: "m/s"),
        FITProfile.Field(61, "avg_neg_vertical_speed", .base(.sint16), scale: 1000, units: "m/s"),
        FITProfile.Field(62, "max_pos_vertical_speed", .base(.sint16), scale: 1000, units: "m/s"),
        FITProfile.Field(63, "max_neg_vertical_speed", .base(.sint16), scale: 1000, units: "m/s"),
        FITProfile.Field(64, "min_heart_rate", .base(.uint8), units: "bpm"),
        FITProfile.Field(65, "time_in_hr_zone", .base(.uint32), array: true, scale: 1000, units: "s"),
        FITProfile.Field(66, "time_in_speed_zone", .base(.uint32), array: true, scale: 1000, units: "s"),
        FITProfile.Field(67, "time_in_cadence_zone", .base(.uint32), array: true, scale: 1000, units: "s"),
        FITProfile.Field(68, "time_in_power_zone", .base(.uint32), array: true, scale: 1000, units: "s"),
        FITProfile.Field(69, "avg_lap_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(70, "best_lap_index", .base(.uint16)),
        FITProfile.Field(71, "min_altitude", .base(.uint16), scale: 5, offset: 500, units: "m", components: [FITProfile.Component(127, bits: 16, scale: 5, offset: 500, units: "m")]),
        FITProfile.Field(78, "active_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(79, "avg_strokes_per_length", .base(.uint16), scale: 10, units: "strokes/length"),
        FITProfile.Field(80, "avg_swolf", .base(.uint16)),
        FITProfile.Field(82, "player_score", .base(.uint16)),
        FITProfile.Field(83, "opponent_score", .base(.uint16)),
        FITProfile.Field(84, "opponent_name", .base(.string)),
        FITProfile.Field(85, "stroke_count", .base(.uint16), array: true, units: "counts"),
        FITProfile.Field(86, "zone_count", .base(.uint16), array: true, units: "counts"),
        FITProfile.Field(87, "max_ball_speed", .base(.uint16), scale: 100, units: "m/s"),
        FITProfile.Field(88, "avg_ball_speed", .base(.uint16), scale: 100, units: "m/s"),
        FITProfile.Field(89, "avg_vertical_oscillation", .base(.uint16), scale: 10, units: "mm"),
        FITProfile.Field(90, "avg_stance_time_percent", .base(.uint16), scale: 100, units: "percent"),
        FITProfile.Field(91, "avg_stance_time", .base(.uint16), scale: 10, units: "ms"),
        FITProfile.Field(92, "avg_fractional_cadence", .base(.uint8), scale: 128, units: "rpm"),
        FITProfile.Field(93, "max_fractional_cadence", .base(.uint8), scale: 128, units: "rpm"),
        FITProfile.Field(94, "total_fractional_cycles", .base(.uint8), scale: 128, units: "cycles"),
        FITProfile.Field(95, "avg_total_hemoglobin_conc", .base(.uint16), array: true, scale: 100, units: "g/dL"),
        FITProfile.Field(96, "min_total_hemoglobin_conc", .base(.uint16), array: true, scale: 100, units: "g/dL"),
        FITProfile.Field(97, "max_total_hemoglobin_conc", .base(.uint16), array: true, scale: 100, units: "g/dL"),
        FITProfile.Field(98, "avg_saturated_hemoglobin_percent", .base(.uint16), array: true, scale: 10, units: "%"),
        FITProfile.Field(99, "min_saturated_hemoglobin_percent", .base(.uint16), array: true, scale: 10, units: "%"),
        FITProfile.Field(100, "max_saturated_hemoglobin_percent", .base(.uint16), array: true, scale: 10, units: "%"),
        FITProfile.Field(101, "avg_left_torque_effectiveness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(102, "avg_right_torque_effectiveness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(103, "avg_left_pedal_smoothness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(104, "avg_right_pedal_smoothness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(105, "avg_combined_pedal_smoothness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(106, "num_segment_laps", .base(.uint16)),
        FITProfile.Field(107, "front_gear_shift_count", .base(.uint16)),
        FITProfile.Field(108, "rear_gear_shift_count", .base(.uint16)),
        FITProfile.Field(110, "sport_profile_name", .base(.string)),
        FITProfile.Field(111, "sport_index", .base(.uint8)),
        FITProfile.Field(112, "time_standing", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(113, "stand_count", .base(.uint16)),
        FITProfile.Field(114, "avg_left_pco", .base(.sint8), units: "mm"),
        FITProfile.Field(115, "avg_right_pco", .base(.sint8), units: "mm"),
        FITProfile.Field(116, "avg_left_power_phase", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(117, "avg_left_power_phase_peak", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(118, "avg_right_power_phase", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(119, "avg_right_power_phase_peak", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(120, "avg_power_position", .base(.uint16), array: true, units: "watts"),
        FITProfile.Field(121, "max_power_position", .base(.uint16), array: true, units: "watts"),
        FITProfile.Field(122, "avg_cadence_position", .base(.uint8), array: true, units: "rpm"),
        FITProfile.Field(123, "max_cadence_position", .base(.uint8), array: true, units: "rpm"),
        FITProfile.Field(124, "enhanced_avg_speed", .base(.uint32), scale: 1000, units: "m/s"),
        FITProfile.Field(125, "enhanced_max_speed", .base(.uint32), scale: 1000, units: "m/s"),
        FITProfile.Field(126, "enhanced_avg_altitude", .base(.uint32), scale: 5, offset: 500, units: "m"),
        FITProfile.Field(127, "enhanced_min_altitude", .base(.uint32), scale: 5, offset: 500, units: "m"),
        FITProfile.Field(128, "enhanced_max_altitude", .base(.uint32), scale: 5, offset: 500, units: "m"),
        FITProfile.Field(129, "avg_lev_motor_power", .base(.uint16), units: "watts"),
        FITProfile.Field(130, "max_lev_motor_power", .base(.uint16), units: "watts"),
        FITProfile.Field(131, "lev_battery_consumption", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(132, "avg_vertical_ratio", .base(.uint16), scale: 100, units: "percent"),
        FITProfile.Field(133, "avg_stance_time_balance", .base(.uint16), scale: 100, units: "percent"),
        FITProfile.Field(134, "avg_step_length", .base(.uint16), scale: 10, units: "mm"),
        FITProfile.Field(137, "total_anaerobic_training_effect", .base(.uint8), scale: 10),
        FITProfile.Field(139, "avg_vam", .base(.uint16), scale: 1000, units: "m/s"),
        FITProfile.Field(140, "avg_depth", .base(.uint32), scale: 1000, units: "m"),
        FITProfile.Field(141, "max_depth", .base(.uint32), scale: 1000, units: "m"),
        FITProfile.Field(142, "surface_interval", .base(.uint32), units: "s"),
        FITProfile.Field(143, "start_cns", .base(.uint8), units: "percent"),
        FITProfile.Field(144, "end_cns", .base(.uint8), units: "percent"),
        FITProfile.Field(145, "start_n2", .base(.uint16), units: "percent"),
        FITProfile.Field(146, "end_n2", .base(.uint16), units: "percent"),
        FITProfile.Field(147, "avg_respiration_rate", .base(.uint8), components: [FITProfile.Component(169, bits: 8)]),
        FITProfile.Field(148, "max_respiration_rate", .base(.uint8), components: [FITProfile.Component(170, bits: 8)]),
        FITProfile.Field(149, "min_respiration_rate", .base(.uint8), components: [FITProfile.Component(180, bits: 8)]),
        FITProfile.Field(150, "min_temperature", .base(.sint8), units: "C"),
        FITProfile.Field(155, "o2_toxicity", .base(.uint16), units: "OTUs"),
        FITProfile.Field(156, "dive_number", .base(.uint32)),
        FITProfile.Field(168, "training_load_peak", .base(.sint32), scale: 65536),
        FITProfile.Field(169, "enhanced_avg_respiration_rate", .base(.uint16), scale: 100, units: "Breaths/min"),
        FITProfile.Field(170, "enhanced_max_respiration_rate", .base(.uint16), scale: 100, units: "Breaths/min"),
        FITProfile.Field(180, "enhanced_min_respiration_rate", .base(.uint16), scale: 100),
        FITProfile.Field(181, "total_grit", .base(.float32), units: "kGrit"),
        FITProfile.Field(182, "total_flow", .base(.float32), units: "Flow"),
        FITProfile.Field(183, "jump_count", .base(.uint16)),
        FITProfile.Field(186, "avg_grit", .base(.float32), units: "kGrit"),
        FITProfile.Field(187, "avg_flow", .base(.float32), units: "Flow"),
        FITProfile.Field(192, "workout_feel", .base(.uint8)),
        FITProfile.Field(193, "workout_rpe", .base(.uint8)),
        FITProfile.Field(194, "avg_spo2", .base(.uint8), units: "percent"),
        FITProfile.Field(195, "avg_stress", .base(.uint8), units: "percent"),
        FITProfile.Field(196, "metabolic_calories", .base(.uint16), units: "kcal"),
        FITProfile.Field(197, "sdrr_hrv", .base(.uint8), units: "mS"),
        FITProfile.Field(198, "rmssd_hrv", .base(.uint8), units: "mS"),
        FITProfile.Field(199, "total_fractional_ascent", .base(.uint8), scale: 100, units: "m"),
        FITProfile.Field(200, "total_fractional_descent", .base(.uint8), scale: 100, units: "m"),
        FITProfile.Field(208, "avg_core_temperature", .base(.uint16), scale: 100, units: "C"),
        FITProfile.Field(209, "min_core_temperature", .base(.uint16), scale: 100, units: "C"),
        FITProfile.Field(210, "max_core_temperature", .base(.uint16), scale: 100, units: "C"),
        FITProfile.Field(211, "avg_grade_adjusted_speed", .base(.uint32), scale: 1000, units: "m/s"),
    ])

    static let m_lap = FITProfile.Message(19, "lap", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "event", .enumeration(FITGarminTypes.t_event)),
        FITProfile.Field(1, "event_type", .enumeration(FITGarminTypes.t_event_type)),
        FITProfile.Field(2, "start_time", .dateTime),
        FITProfile.Field(3, "start_position_lat", .base(.sint32), units: "semicircles"),
        FITProfile.Field(4, "start_position_long", .base(.sint32), units: "semicircles"),
        FITProfile.Field(5, "end_position_lat", .base(.sint32), units: "semicircles"),
        FITProfile.Field(6, "end_position_long", .base(.sint32), units: "semicircles"),
        FITProfile.Field(7, "total_elapsed_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(8, "total_timer_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(9, "total_distance", .base(.uint32), scale: 100, units: "m"),
        FITProfile.Field(10, "total_cycles", .base(.uint32), units: "cycles", subfields: [
            FITProfile.Subfield("total_strides", .base(.uint32), units: "strides", references: [FITProfile.Reference(25, 1), FITProfile.Reference(25, 11)]),
            FITProfile.Subfield("total_strokes", .base(.uint32), units: "strokes", references: [FITProfile.Reference(25, 2), FITProfile.Reference(25, 5), FITProfile.Reference(25, 15), FITProfile.Reference(25, 37)]),
            FITProfile.Subfield("total_pushes", .base(.uint32), units: "pushes", references: [FITProfile.Reference(25, 66), FITProfile.Reference(25, 65)]),
        ]),
        FITProfile.Field(11, "total_calories", .base(.uint16), units: "kcal"),
        FITProfile.Field(12, "total_fat_calories", .base(.uint16), units: "kcal"),
        FITProfile.Field(13, "avg_speed", .base(.uint16), scale: 1000, units: "m/s", components: [FITProfile.Component(110, bits: 16, scale: 1000, units: "m/s")]),
        FITProfile.Field(14, "max_speed", .base(.uint16), scale: 1000, units: "m/s", components: [FITProfile.Component(111, bits: 16, scale: 1000, units: "m/s")]),
        FITProfile.Field(15, "avg_heart_rate", .base(.uint8), units: "bpm"),
        FITProfile.Field(16, "max_heart_rate", .base(.uint8), units: "bpm"),
        FITProfile.Field(17, "avg_cadence", .base(.uint8), units: "rpm", subfields: [
            FITProfile.Subfield("avg_running_cadence", .base(.uint8), units: "strides/min", references: [FITProfile.Reference(25, 1)]),
            FITProfile.Subfield("avg_swimming_cadence", .base(.uint8), units: "strokes/min", references: [FITProfile.Reference(25, 5)]),
            FITProfile.Subfield("avg_paddlesport_cadence", .base(.uint8), units: "strokes/min", references: [FITProfile.Reference(25, 15), FITProfile.Reference(25, 37)]),
            FITProfile.Subfield("avg_push_cadence", .base(.uint8), units: "pushes/min", references: [FITProfile.Reference(25, 66), FITProfile.Reference(25, 65)]),
        ]),
        FITProfile.Field(18, "max_cadence", .base(.uint8), units: "rpm", subfields: [
            FITProfile.Subfield("max_running_cadence", .base(.uint8), units: "strides/min", references: [FITProfile.Reference(25, 1)]),
            FITProfile.Subfield("max_swimming_cadence", .base(.uint8), units: "strokes/min", references: [FITProfile.Reference(25, 5)]),
            FITProfile.Subfield("max_paddlesport_cadence", .base(.uint8), units: "strokes/min", references: [FITProfile.Reference(25, 15), FITProfile.Reference(25, 37)]),
            FITProfile.Subfield("max_push_cadence", .base(.uint8), units: "pushes/min", references: [FITProfile.Reference(25, 66), FITProfile.Reference(25, 65)]),
        ]),
        FITProfile.Field(19, "avg_power", .base(.uint16), units: "watts"),
        FITProfile.Field(20, "max_power", .base(.uint16), units: "watts"),
        FITProfile.Field(21, "total_ascent", .base(.uint16), units: "m"),
        FITProfile.Field(22, "total_descent", .base(.uint16), units: "m"),
        FITProfile.Field(23, "intensity", .enumeration(FITGarminTypes.t_intensity)),
        FITProfile.Field(24, "lap_trigger", .enumeration(FITGarminTypes.t_lap_trigger)),
        FITProfile.Field(25, "sport", .enumeration(FITGarminTypes.t_sport)),
        FITProfile.Field(26, "event_group", .base(.uint8)),
        FITProfile.Field(27, "nec_lat", .base(.sint32), units: "semicircles"),
        FITProfile.Field(28, "nec_long", .base(.sint32), units: "semicircles"),
        FITProfile.Field(29, "swc_lat", .base(.sint32), units: "semicircles"),
        FITProfile.Field(30, "swc_long", .base(.sint32), units: "semicircles"),
        FITProfile.Field(32, "num_lengths", .base(.uint16), units: "lengths"),
        FITProfile.Field(33, "normalized_power", .base(.uint16), units: "watts"),
        FITProfile.Field(34, "left_right_balance", .base(.uint16)),
        FITProfile.Field(35, "first_length_index", .base(.uint16)),
        FITProfile.Field(37, "avg_stroke_distance", .base(.uint16), scale: 100, units: "m"),
        FITProfile.Field(38, "swim_stroke", .enumeration(FITGarminTypes.t_swim_stroke)),
        FITProfile.Field(39, "sub_sport", .enumeration(FITGarminTypes.t_sub_sport)),
        FITProfile.Field(40, "num_active_lengths", .base(.uint16), units: "lengths"),
        FITProfile.Field(41, "total_work", .base(.uint32), units: "J"),
        FITProfile.Field(42, "avg_altitude", .base(.uint16), scale: 5, offset: 500, units: "m", components: [FITProfile.Component(112, bits: 16, scale: 5, offset: 500, units: "m")]),
        FITProfile.Field(43, "max_altitude", .base(.uint16), scale: 5, offset: 500, units: "m", components: [FITProfile.Component(114, bits: 16, scale: 5, offset: 500, units: "m")]),
        FITProfile.Field(44, "gps_accuracy", .base(.uint8), units: "m"),
        FITProfile.Field(45, "avg_grade", .base(.sint16), scale: 100, units: "%"),
        FITProfile.Field(46, "avg_pos_grade", .base(.sint16), scale: 100, units: "%"),
        FITProfile.Field(47, "avg_neg_grade", .base(.sint16), scale: 100, units: "%"),
        FITProfile.Field(48, "max_pos_grade", .base(.sint16), scale: 100, units: "%"),
        FITProfile.Field(49, "max_neg_grade", .base(.sint16), scale: 100, units: "%"),
        FITProfile.Field(50, "avg_temperature", .base(.sint8), units: "C"),
        FITProfile.Field(51, "max_temperature", .base(.sint8), units: "C"),
        FITProfile.Field(52, "total_moving_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(53, "avg_pos_vertical_speed", .base(.sint16), scale: 1000, units: "m/s"),
        FITProfile.Field(54, "avg_neg_vertical_speed", .base(.sint16), scale: 1000, units: "m/s"),
        FITProfile.Field(55, "max_pos_vertical_speed", .base(.sint16), scale: 1000, units: "m/s"),
        FITProfile.Field(56, "max_neg_vertical_speed", .base(.sint16), scale: 1000, units: "m/s"),
        FITProfile.Field(57, "time_in_hr_zone", .base(.uint32), array: true, scale: 1000, units: "s"),
        FITProfile.Field(58, "time_in_speed_zone", .base(.uint32), array: true, scale: 1000, units: "s"),
        FITProfile.Field(59, "time_in_cadence_zone", .base(.uint32), array: true, scale: 1000, units: "s"),
        FITProfile.Field(60, "time_in_power_zone", .base(.uint32), array: true, scale: 1000, units: "s"),
        FITProfile.Field(61, "repetition_num", .base(.uint16)),
        FITProfile.Field(62, "min_altitude", .base(.uint16), scale: 5, offset: 500, units: "m", components: [FITProfile.Component(113, bits: 16, scale: 5, offset: 500, units: "m")]),
        FITProfile.Field(63, "min_heart_rate", .base(.uint8), units: "bpm"),
        FITProfile.Field(70, "active_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(71, "wkt_step_index", .base(.uint16)),
        FITProfile.Field(73, "avg_swolf", .base(.uint16)),
        FITProfile.Field(74, "opponent_score", .base(.uint16)),
        FITProfile.Field(75, "stroke_count", .base(.uint16), array: true, units: "counts"),
        FITProfile.Field(76, "zone_count", .base(.uint16), array: true, units: "counts"),
        FITProfile.Field(77, "avg_vertical_oscillation", .base(.uint16), scale: 10, units: "mm"),
        FITProfile.Field(78, "avg_stance_time_percent", .base(.uint16), scale: 100, units: "percent"),
        FITProfile.Field(79, "avg_stance_time", .base(.uint16), scale: 10, units: "ms"),
        FITProfile.Field(80, "avg_fractional_cadence", .base(.uint8), scale: 128, units: "rpm"),
        FITProfile.Field(81, "max_fractional_cadence", .base(.uint8), scale: 128, units: "rpm"),
        FITProfile.Field(82, "total_fractional_cycles", .base(.uint8), scale: 128, units: "cycles"),
        FITProfile.Field(83, "player_score", .base(.uint16)),
        FITProfile.Field(84, "avg_total_hemoglobin_conc", .base(.uint16), array: true, scale: 100, units: "g/dL"),
        FITProfile.Field(85, "min_total_hemoglobin_conc", .base(.uint16), array: true, scale: 100, units: "g/dL"),
        FITProfile.Field(86, "max_total_hemoglobin_conc", .base(.uint16), array: true, scale: 100, units: "g/dL"),
        FITProfile.Field(87, "avg_saturated_hemoglobin_percent", .base(.uint16), array: true, scale: 10, units: "%"),
        FITProfile.Field(88, "min_saturated_hemoglobin_percent", .base(.uint16), array: true, scale: 10, units: "%"),
        FITProfile.Field(89, "max_saturated_hemoglobin_percent", .base(.uint16), array: true, scale: 10, units: "%"),
        FITProfile.Field(90, "avg_strokes_per_length", .base(.uint16), scale: 10, units: "strokes / length"),
        FITProfile.Field(91, "avg_left_torque_effectiveness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(92, "avg_right_torque_effectiveness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(93, "avg_left_pedal_smoothness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(94, "avg_right_pedal_smoothness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(95, "avg_combined_pedal_smoothness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(96, "front_gear_shift_count", .base(.uint16)),
        FITProfile.Field(97, "rear_gear_shift_count", .base(.uint16)),
        FITProfile.Field(98, "time_standing", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(99, "stand_count", .base(.uint16)),
        FITProfile.Field(100, "avg_left_pco", .base(.sint8), units: "mm"),
        FITProfile.Field(101, "avg_right_pco", .base(.sint8), units: "mm"),
        FITProfile.Field(102, "avg_left_power_phase", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(103, "avg_left_power_phase_peak", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(104, "avg_right_power_phase", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(105, "avg_right_power_phase_peak", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(106, "avg_power_position", .base(.uint16), array: true, units: "watts"),
        FITProfile.Field(107, "max_power_position", .base(.uint16), array: true, units: "watts"),
        FITProfile.Field(108, "avg_cadence_position", .base(.uint8), array: true, units: "rpm"),
        FITProfile.Field(109, "max_cadence_position", .base(.uint8), array: true, units: "rpm"),
        FITProfile.Field(110, "enhanced_avg_speed", .base(.uint32), scale: 1000, units: "m/s"),
        FITProfile.Field(111, "enhanced_max_speed", .base(.uint32), scale: 1000, units: "m/s"),
        FITProfile.Field(112, "enhanced_avg_altitude", .base(.uint32), scale: 5, offset: 500, units: "m"),
        FITProfile.Field(113, "enhanced_min_altitude", .base(.uint32), scale: 5, offset: 500, units: "m"),
        FITProfile.Field(114, "enhanced_max_altitude", .base(.uint32), scale: 5, offset: 500, units: "m"),
        FITProfile.Field(115, "avg_lev_motor_power", .base(.uint16), units: "watts"),
        FITProfile.Field(116, "max_lev_motor_power", .base(.uint16), units: "watts"),
        FITProfile.Field(117, "lev_battery_consumption", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(118, "avg_vertical_ratio", .base(.uint16), scale: 100, units: "percent"),
        FITProfile.Field(119, "avg_stance_time_balance", .base(.uint16), scale: 100, units: "percent"),
        FITProfile.Field(120, "avg_step_length", .base(.uint16), scale: 10, units: "mm"),
        FITProfile.Field(121, "avg_vam", .base(.uint16), scale: 1000, units: "m/s"),
        FITProfile.Field(122, "avg_depth", .base(.uint32), scale: 1000, units: "m"),
        FITProfile.Field(123, "max_depth", .base(.uint32), scale: 1000, units: "m"),
        FITProfile.Field(124, "min_temperature", .base(.sint8), units: "C"),
        FITProfile.Field(136, "enhanced_avg_respiration_rate", .base(.uint16), scale: 100, units: "Breaths/min"),
        FITProfile.Field(137, "enhanced_max_respiration_rate", .base(.uint16), scale: 100, units: "Breaths/min"),
        FITProfile.Field(147, "avg_respiration_rate", .base(.uint8), components: [FITProfile.Component(136, bits: 8)]),
        FITProfile.Field(148, "max_respiration_rate", .base(.uint8), components: [FITProfile.Component(137, bits: 8)]),
        FITProfile.Field(149, "total_grit", .base(.float32), units: "kGrit"),
        FITProfile.Field(150, "total_flow", .base(.float32), units: "Flow"),
        FITProfile.Field(151, "jump_count", .base(.uint16)),
        FITProfile.Field(153, "avg_grit", .base(.float32), units: "kGrit"),
        FITProfile.Field(154, "avg_flow", .base(.float32), units: "Flow"),
        FITProfile.Field(155, "metabolic_calories", .base(.uint16), units: "kcal"),
        FITProfile.Field(156, "total_fractional_ascent", .base(.uint8), scale: 100, units: "m"),
        FITProfile.Field(157, "total_fractional_descent", .base(.uint8), scale: 100, units: "m"),
        FITProfile.Field(158, "avg_core_temperature", .base(.uint16), scale: 100, units: "C"),
        FITProfile.Field(159, "min_core_temperature", .base(.uint16), scale: 100, units: "C"),
        FITProfile.Field(160, "max_core_temperature", .base(.uint16), scale: 100, units: "C"),
        FITProfile.Field(161, "avg_grade_adjusted_speed", .base(.uint32), scale: 1000, units: "m/s"),
    ])

    static let m_length = FITProfile.Message(101, "length", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(253, "timestamp", .dateTime),
        FITProfile.Field(0, "event", .enumeration(FITGarminTypes.t_event)),
        FITProfile.Field(1, "event_type", .enumeration(FITGarminTypes.t_event_type)),
        FITProfile.Field(2, "start_time", .dateTime),
        FITProfile.Field(3, "total_elapsed_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(4, "total_timer_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(5, "total_strokes", .base(.uint16), units: "strokes"),
        FITProfile.Field(6, "avg_speed", .base(.uint16), scale: 1000, units: "m/s"),
        FITProfile.Field(7, "swim_stroke", .enumeration(FITGarminTypes.t_swim_stroke), units: "swim_stroke"),
        FITProfile.Field(9, "avg_swimming_cadence", .base(.uint8), units: "strokes/min"),
        FITProfile.Field(10, "event_group", .base(.uint8)),
        FITProfile.Field(11, "total_calories", .base(.uint16), units: "kcal"),
        FITProfile.Field(12, "length_type", .enumeration(FITGarminTypes.t_length_type)),
        FITProfile.Field(18, "player_score", .base(.uint16)),
        FITProfile.Field(19, "opponent_score", .base(.uint16)),
        FITProfile.Field(20, "stroke_count", .base(.uint16), array: true, units: "counts"),
        FITProfile.Field(21, "zone_count", .base(.uint16), array: true, units: "counts"),
        FITProfile.Field(22, "enhanced_avg_respiration_rate", .base(.uint16), scale: 100, units: "Breaths/min"),
        FITProfile.Field(23, "enhanced_max_respiration_rate", .base(.uint16), scale: 100, units: "Breaths/min"),
        FITProfile.Field(24, "avg_respiration_rate", .base(.uint8), components: [FITProfile.Component(22, bits: 8)]),
        FITProfile.Field(25, "max_respiration_rate", .base(.uint8), components: [FITProfile.Component(23, bits: 8)]),
        FITProfile.Field(26, "metabolic_calories", .base(.uint16), units: "kcal"),
    ])

    static let m_record = FITProfile.Message(20, "record", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "position_lat", .base(.sint32), units: "semicircles"),
        FITProfile.Field(1, "position_long", .base(.sint32), units: "semicircles"),
        FITProfile.Field(2, "altitude", .base(.uint16), scale: 5, offset: 500, units: "m", components: [FITProfile.Component(78, bits: 16, scale: 5, offset: 500, units: "m")]),
        FITProfile.Field(3, "heart_rate", .base(.uint8), units: "bpm"),
        FITProfile.Field(4, "cadence", .base(.uint8), units: "rpm"),
        FITProfile.Field(5, "distance", .base(.uint32), scale: 100, units: "m"),
        FITProfile.Field(6, "speed", .base(.uint16), scale: 1000, units: "m/s", components: [FITProfile.Component(73, bits: 16, scale: 1000, units: "m/s")]),
        FITProfile.Field(7, "power", .base(.uint16), units: "watts"),
        FITProfile.Field(8, "compressed_speed_distance", .base(.byte), array: true, components: [FITProfile.Component(6, bits: 12, scale: 100, units: "m/s"), FITProfile.Component(5, bits: 12, scale: 16, units: "m", accumulate: true)]),
        FITProfile.Field(9, "grade", .base(.sint16), scale: 100, units: "%"),
        FITProfile.Field(10, "resistance", .base(.uint8)),
        FITProfile.Field(11, "time_from_course", .base(.sint32), scale: 1000, units: "s"),
        FITProfile.Field(12, "cycle_length", .base(.uint8), scale: 100, units: "m"),
        FITProfile.Field(13, "temperature", .base(.sint8), units: "C"),
        FITProfile.Field(17, "speed_1s", .base(.uint8), array: true, scale: 16, units: "m/s"),
        FITProfile.Field(18, "cycles", .base(.uint8), units: "cycles", components: [FITProfile.Component(19, bits: 8, units: "cycles", accumulate: true)]),
        FITProfile.Field(19, "total_cycles", .base(.uint32), units: "cycles"),
        FITProfile.Field(28, "compressed_accumulated_power", .base(.uint16), units: "watts", components: [FITProfile.Component(29, bits: 16, units: "watts", accumulate: true)]),
        FITProfile.Field(29, "accumulated_power", .base(.uint32), units: "watts"),
        FITProfile.Field(30, "left_right_balance", .base(.uint8)),
        FITProfile.Field(31, "gps_accuracy", .base(.uint8), units: "m"),
        FITProfile.Field(32, "vertical_speed", .base(.sint16), scale: 1000, units: "m/s"),
        FITProfile.Field(33, "calories", .base(.uint16), units: "kcal"),
        FITProfile.Field(39, "vertical_oscillation", .base(.uint16), scale: 10, units: "mm"),
        FITProfile.Field(40, "stance_time_percent", .base(.uint16), scale: 100, units: "percent"),
        FITProfile.Field(41, "stance_time", .base(.uint16), scale: 10, units: "ms"),
        FITProfile.Field(42, "activity_type", .enumeration(FITGarminTypes.t_activity_type)),
        FITProfile.Field(43, "left_torque_effectiveness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(44, "right_torque_effectiveness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(45, "left_pedal_smoothness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(46, "right_pedal_smoothness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(47, "combined_pedal_smoothness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(48, "time128", .base(.uint8), scale: 128, units: "s"),
        FITProfile.Field(49, "stroke_type", .enumeration(FITGarminTypes.t_stroke_type)),
        FITProfile.Field(50, "zone", .base(.uint8)),
        FITProfile.Field(51, "ball_speed", .base(.uint16), scale: 100, units: "m/s"),
        FITProfile.Field(52, "cadence256", .base(.uint16), scale: 256, units: "rpm"),
        FITProfile.Field(53, "fractional_cadence", .base(.uint8), scale: 128, units: "rpm"),
        FITProfile.Field(54, "total_hemoglobin_conc", .base(.uint16), scale: 100, units: "g/dL"),
        FITProfile.Field(55, "total_hemoglobin_conc_min", .base(.uint16), scale: 100, units: "g/dL"),
        FITProfile.Field(56, "total_hemoglobin_conc_max", .base(.uint16), scale: 100, units: "g/dL"),
        FITProfile.Field(57, "saturated_hemoglobin_percent", .base(.uint16), scale: 10, units: "%"),
        FITProfile.Field(58, "saturated_hemoglobin_percent_min", .base(.uint16), scale: 10, units: "%"),
        FITProfile.Field(59, "saturated_hemoglobin_percent_max", .base(.uint16), scale: 10, units: "%"),
        FITProfile.Field(62, "device_index", .enumeration(FITGarminTypes.t_device_index)),
        FITProfile.Field(67, "left_pco", .base(.sint8), units: "mm"),
        FITProfile.Field(68, "right_pco", .base(.sint8), units: "mm"),
        FITProfile.Field(69, "left_power_phase", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(70, "left_power_phase_peak", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(71, "right_power_phase", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(72, "right_power_phase_peak", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(73, "enhanced_speed", .base(.uint32), scale: 1000, units: "m/s"),
        FITProfile.Field(78, "enhanced_altitude", .base(.uint32), scale: 5, offset: 500, units: "m"),
        FITProfile.Field(81, "battery_soc", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(82, "motor_power", .base(.uint16), units: "watts"),
        FITProfile.Field(83, "vertical_ratio", .base(.uint16), scale: 100, units: "percent"),
        FITProfile.Field(84, "stance_time_balance", .base(.uint16), scale: 100, units: "percent"),
        FITProfile.Field(85, "step_length", .base(.uint16), scale: 10, units: "mm"),
        FITProfile.Field(87, "cycle_length16", .base(.uint16), scale: 100, units: "m"),
        FITProfile.Field(91, "absolute_pressure", .base(.uint32), units: "Pa"),
        FITProfile.Field(92, "depth", .base(.uint32), scale: 1000, units: "m"),
        FITProfile.Field(93, "next_stop_depth", .base(.uint32), scale: 1000, units: "m"),
        FITProfile.Field(94, "next_stop_time", .base(.uint32), units: "s"),
        FITProfile.Field(95, "time_to_surface", .base(.uint32), units: "s"),
        FITProfile.Field(96, "ndl_time", .base(.uint32), units: "s"),
        FITProfile.Field(97, "cns_load", .base(.uint8), units: "percent"),
        FITProfile.Field(98, "n2_load", .base(.uint16), units: "percent"),
        FITProfile.Field(99, "respiration_rate", .base(.uint8), units: "s", components: [FITProfile.Component(108, bits: 8, units: "s")]),
        FITProfile.Field(108, "enhanced_respiration_rate", .base(.uint16), scale: 100, units: "Breaths/min"),
        FITProfile.Field(114, "grit", .base(.float32)),
        FITProfile.Field(115, "flow", .base(.float32)),
        FITProfile.Field(116, "current_stress", .base(.uint16), scale: 100),
        FITProfile.Field(117, "ebike_travel_range", .base(.uint16), units: "km"),
        FITProfile.Field(118, "ebike_battery_level", .base(.uint8), units: "percent"),
        FITProfile.Field(119, "ebike_assist_mode", .base(.uint8), units: "depends on sensor"),
        FITProfile.Field(120, "ebike_assist_level_percent", .base(.uint8), units: "percent"),
        FITProfile.Field(123, "air_time_remaining", .base(.uint32), units: "s"),
        FITProfile.Field(124, "pressure_sac", .base(.uint16), scale: 100, units: "bar/min"),
        FITProfile.Field(125, "volume_sac", .base(.uint16), scale: 100, units: "L/min"),
        FITProfile.Field(126, "rmv", .base(.uint16), scale: 100, units: "L/min"),
        FITProfile.Field(127, "ascent_rate", .base(.sint32), scale: 1000, units: "m/s"),
        FITProfile.Field(129, "po2", .base(.uint8), scale: 100, units: "percent"),
        FITProfile.Field(139, "core_temperature", .base(.uint16), scale: 100, units: "C"),
    ])

    static let m_event = FITProfile.Message(21, "event", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "event", .enumeration(FITGarminTypes.t_event)),
        FITProfile.Field(1, "event_type", .enumeration(FITGarminTypes.t_event_type)),
        FITProfile.Field(2, "data16", .base(.uint16), components: [FITProfile.Component(3, bits: 16)]),
        FITProfile.Field(3, "data", .base(.uint32), subfields: [
            FITProfile.Subfield("timer_trigger", .enumeration(FITGarminTypes.t_timer_trigger), references: [FITProfile.Reference(0, 0)]),
            FITProfile.Subfield("course_point_index", .base(.uint16), references: [FITProfile.Reference(0, 10)]),
            FITProfile.Subfield("battery_level", .base(.uint16), scale: 1000, units: "V", references: [FITProfile.Reference(0, 11)]),
            FITProfile.Subfield("virtual_partner_speed", .base(.uint16), scale: 1000, units: "m/s", references: [FITProfile.Reference(0, 12)]),
            FITProfile.Subfield("hr_high_alert", .base(.uint8), units: "bpm", references: [FITProfile.Reference(0, 13)]),
            FITProfile.Subfield("hr_low_alert", .base(.uint8), units: "bpm", references: [FITProfile.Reference(0, 14)]),
            FITProfile.Subfield("speed_high_alert", .base(.uint32), scale: 1000, units: "m/s", references: [FITProfile.Reference(0, 15)]),
            FITProfile.Subfield("speed_low_alert", .base(.uint32), scale: 1000, units: "m/s", references: [FITProfile.Reference(0, 16)]),
            FITProfile.Subfield("cad_high_alert", .base(.uint16), units: "rpm", references: [FITProfile.Reference(0, 17)]),
            FITProfile.Subfield("cad_low_alert", .base(.uint16), units: "rpm", references: [FITProfile.Reference(0, 18)]),
            FITProfile.Subfield("power_high_alert", .base(.uint16), units: "watts", references: [FITProfile.Reference(0, 19)]),
            FITProfile.Subfield("power_low_alert", .base(.uint16), units: "watts", references: [FITProfile.Reference(0, 20)]),
            FITProfile.Subfield("time_duration_alert", .base(.uint32), scale: 1000, units: "s", references: [FITProfile.Reference(0, 23)]),
            FITProfile.Subfield("distance_duration_alert", .base(.uint32), scale: 100, units: "m", references: [FITProfile.Reference(0, 24)]),
            FITProfile.Subfield("calorie_duration_alert", .base(.uint32), units: "calories", references: [FITProfile.Reference(0, 25)]),
            FITProfile.Subfield("fitness_equipment_state", .enumeration(FITGarminTypes.t_fitness_equipment_state), references: [FITProfile.Reference(0, 27)]),
            FITProfile.Subfield("sport_point", .base(.uint32), components: [FITProfile.Component(7, bits: 16), FITProfile.Component(8, bits: 16)], references: [FITProfile.Reference(0, 33)]),
            FITProfile.Subfield("gear_change_data", .base(.uint32), components: [FITProfile.Component(11, bits: 8), FITProfile.Component(12, bits: 8), FITProfile.Component(9, bits: 8), FITProfile.Component(10, bits: 8)], references: [FITProfile.Reference(0, 42), FITProfile.Reference(0, 43)]),
            FITProfile.Subfield("rider_position", .enumeration(FITGarminTypes.t_rider_position_type), references: [FITProfile.Reference(0, 44)]),
            FITProfile.Subfield("comm_timeout", .enumeration(FITGarminTypes.t_comm_timeout_type), references: [FITProfile.Reference(0, 47)]),
            FITProfile.Subfield("dive_alert", .enumeration(FITGarminTypes.t_dive_alert), references: [FITProfile.Reference(0, 56)]),
            FITProfile.Subfield("auto_activity_detect_duration", .base(.uint16), units: "min", references: [FITProfile.Reference(0, 54)]),
            FITProfile.Subfield("radar_threat_alert", .base(.uint32), components: [FITProfile.Component(21, bits: 8), FITProfile.Component(22, bits: 8), FITProfile.Component(23, bits: 8, scale: 10), FITProfile.Component(24, bits: 8, scale: 10)], references: [FITProfile.Reference(0, 75)]),
        ]),
        FITProfile.Field(4, "event_group", .base(.uint8)),
        FITProfile.Field(7, "score", .base(.uint16)),
        FITProfile.Field(8, "opponent_score", .base(.uint16)),
        FITProfile.Field(9, "front_gear_num", .base(.uint8z)),
        FITProfile.Field(10, "front_gear", .base(.uint8z)),
        FITProfile.Field(11, "rear_gear_num", .base(.uint8z)),
        FITProfile.Field(12, "rear_gear", .base(.uint8z)),
        FITProfile.Field(13, "device_index", .enumeration(FITGarminTypes.t_device_index)),
        FITProfile.Field(14, "activity_type", .enumeration(FITGarminTypes.t_activity_type)),
        FITProfile.Field(15, "start_timestamp", .dateTime, units: "s", subfields: [
            FITProfile.Subfield("auto_activity_detect_start_timestamp", .dateTime, units: "s", references: [FITProfile.Reference(0, 54)]),
        ]),
        FITProfile.Field(21, "radar_threat_level_max", .enumeration(FITGarminTypes.t_radar_threat_level_type)),
        FITProfile.Field(22, "radar_threat_count", .base(.uint8)),
        FITProfile.Field(23, "radar_threat_avg_approach_speed", .base(.uint8), scale: 10, units: "m/s"),
        FITProfile.Field(24, "radar_threat_max_approach_speed", .base(.uint8), scale: 10, units: "m/s"),
    ])

    static let m_device_info = FITProfile.Message(23, "device_info", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "device_index", .enumeration(FITGarminTypes.t_device_index)),
        FITProfile.Field(1, "device_type", .base(.uint8), subfields: [
            FITProfile.Subfield("ble_device_type", .enumeration(FITGarminTypes.t_ble_device_type), references: [FITProfile.Reference(25, 3)]),
            FITProfile.Subfield("antplus_device_type", .enumeration(FITGarminTypes.t_antplus_device_type), references: [FITProfile.Reference(25, 1)]),
            FITProfile.Subfield("ant_device_type", .base(.uint8), references: [FITProfile.Reference(25, 0)]),
            FITProfile.Subfield("local_device_type", .enumeration(FITGarminTypes.t_local_device_type), references: [FITProfile.Reference(25, 5)]),
        ]),
        FITProfile.Field(2, "manufacturer", .enumeration(FITGarminTypes.t_manufacturer)),
        FITProfile.Field(3, "serial_number", .base(.uint32z)),
        FITProfile.Field(4, "product", .base(.uint16), subfields: [
            FITProfile.Subfield("favero_product", .enumeration(FITGarminTypes.t_favero_product), references: [FITProfile.Reference(2, 263)]),
            FITProfile.Subfield("garmin_product", .enumeration(FITGarminTypes.t_garmin_product), references: [FITProfile.Reference(2, 1), FITProfile.Reference(2, 15), FITProfile.Reference(2, 13), FITProfile.Reference(2, 89)]),
        ]),
        FITProfile.Field(5, "software_version", .base(.uint16), scale: 100),
        FITProfile.Field(6, "hardware_version", .base(.uint8)),
        FITProfile.Field(7, "cum_operating_time", .base(.uint32), units: "s"),
        FITProfile.Field(10, "battery_voltage", .base(.uint16), scale: 256, units: "V"),
        FITProfile.Field(11, "battery_status", .enumeration(FITGarminTypes.t_battery_status)),
        FITProfile.Field(18, "sensor_position", .enumeration(FITGarminTypes.t_body_location)),
        FITProfile.Field(19, "descriptor", .base(.string)),
        FITProfile.Field(20, "ant_transmission_type", .base(.uint8z)),
        FITProfile.Field(21, "ant_device_number", .base(.uint16z)),
        FITProfile.Field(22, "ant_network", .enumeration(FITGarminTypes.t_ant_network)),
        FITProfile.Field(25, "source_type", .enumeration(FITGarminTypes.t_source_type)),
        FITProfile.Field(27, "product_name", .base(.string)),
        FITProfile.Field(32, "battery_level", .base(.uint8), units: "%"),
    ])

    static let m_device_aux_battery_info = FITProfile.Message(375, "device_aux_battery_info", [
        FITProfile.Field(253, "timestamp", .dateTime),
        FITProfile.Field(0, "device_index", .enumeration(FITGarminTypes.t_device_index)),
        FITProfile.Field(1, "battery_voltage", .base(.uint16), scale: 256, units: "V"),
        FITProfile.Field(2, "battery_status", .enumeration(FITGarminTypes.t_battery_status)),
        FITProfile.Field(3, "battery_identifier", .base(.uint8)),
    ])

    static let m_training_file = FITProfile.Message(72, "training_file", [
        FITProfile.Field(253, "timestamp", .dateTime),
        FITProfile.Field(0, "type", .enumeration(FITGarminTypes.t_file)),
        FITProfile.Field(1, "manufacturer", .enumeration(FITGarminTypes.t_manufacturer)),
        FITProfile.Field(2, "product", .base(.uint16), subfields: [
            FITProfile.Subfield("favero_product", .enumeration(FITGarminTypes.t_favero_product), references: [FITProfile.Reference(1, 263)]),
            FITProfile.Subfield("garmin_product", .enumeration(FITGarminTypes.t_garmin_product), references: [FITProfile.Reference(1, 1), FITProfile.Reference(1, 15), FITProfile.Reference(1, 13), FITProfile.Reference(1, 89)]),
        ]),
        FITProfile.Field(3, "serial_number", .base(.uint32z)),
        FITProfile.Field(4, "time_created", .dateTime),
    ])

    static let m_battery = FITProfile.Message(104, "battery", [
        FITProfile.Field(253, "timestamp", .dateTime),
        FITProfile.Field(2, "capacity", .base(.uint8), units: "%"),
    ])

    static let m_weather_conditions = FITProfile.Message(128, "weather_conditions", [
        FITProfile.Field(253, "timestamp", .dateTime),
        FITProfile.Field(0, "weather_report", .enumeration(FITGarminTypes.t_weather_report)),
        FITProfile.Field(1, "temperature", .base(.sint8), units: "C"),
        FITProfile.Field(2, "condition", .enumeration(FITGarminTypes.t_weather_status)),
        FITProfile.Field(3, "wind_direction", .base(.uint16), units: "degrees"),
        FITProfile.Field(4, "wind_speed", .base(.uint16), scale: 1000, units: "m/s"),
        FITProfile.Field(5, "precipitation_probability", .base(.uint8)),
        FITProfile.Field(6, "temperature_feels_like", .base(.sint8), units: "C"),
        FITProfile.Field(7, "relative_humidity", .base(.uint8)),
        FITProfile.Field(8, "location", .base(.string)),
        FITProfile.Field(9, "observed_at_time", .dateTime),
        FITProfile.Field(10, "observed_location_lat", .base(.sint32), units: "semicircles"),
        FITProfile.Field(11, "observed_location_long", .base(.sint32), units: "semicircles"),
        FITProfile.Field(12, "day_of_week", .enumeration(FITGarminTypes.t_day_of_week)),
        FITProfile.Field(13, "high_temperature", .base(.sint8), units: "C"),
        FITProfile.Field(14, "low_temperature", .base(.sint8), units: "C"),
    ])

    static let m_weather_alert = FITProfile.Message(129, "weather_alert", [
        FITProfile.Field(253, "timestamp", .dateTime),
        FITProfile.Field(0, "report_id", .base(.string)),
        FITProfile.Field(1, "issue_time", .dateTime),
        FITProfile.Field(2, "expire_time", .dateTime),
        FITProfile.Field(3, "severity", .enumeration(FITGarminTypes.t_weather_severity)),
        FITProfile.Field(4, "type", .enumeration(FITGarminTypes.t_weather_severe_type)),
    ])

    static let m_gps_metadata = FITProfile.Message(160, "gps_metadata", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "timestamp_ms", .base(.uint16), units: "ms"),
        FITProfile.Field(1, "position_lat", .base(.sint32), units: "semicircles"),
        FITProfile.Field(2, "position_long", .base(.sint32), units: "semicircles"),
        FITProfile.Field(3, "enhanced_altitude", .base(.uint32), scale: 5, offset: 500, units: "m"),
        FITProfile.Field(4, "enhanced_speed", .base(.uint32), scale: 1000, units: "m/s"),
        FITProfile.Field(5, "heading", .base(.uint16), scale: 100, units: "degrees"),
        FITProfile.Field(6, "utc_timestamp", .dateTime, units: "s"),
        FITProfile.Field(7, "velocity", .base(.sint16), array: true, scale: 100, units: "m/s"),
    ])

    static let m_camera_event = FITProfile.Message(161, "camera_event", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "timestamp_ms", .base(.uint16), units: "ms"),
        FITProfile.Field(1, "camera_event_type", .enumeration(FITGarminTypes.t_camera_event_type)),
        FITProfile.Field(2, "camera_file_uuid", .base(.string)),
        FITProfile.Field(3, "camera_orientation", .enumeration(FITGarminTypes.t_camera_orientation_type)),
    ])

    static let m_gyroscope_data = FITProfile.Message(164, "gyroscope_data", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "timestamp_ms", .base(.uint16), units: "ms"),
        FITProfile.Field(1, "sample_time_offset", .base(.uint16), array: true, units: "ms"),
        FITProfile.Field(2, "gyro_x", .base(.uint16), array: true, units: "counts"),
        FITProfile.Field(3, "gyro_y", .base(.uint16), array: true, units: "counts"),
        FITProfile.Field(4, "gyro_z", .base(.uint16), array: true, units: "counts"),
        FITProfile.Field(5, "calibrated_gyro_x", .base(.float32), array: true, units: "deg/s"),
        FITProfile.Field(6, "calibrated_gyro_y", .base(.float32), array: true, units: "deg/s"),
        FITProfile.Field(7, "calibrated_gyro_z", .base(.float32), array: true, units: "deg/s"),
    ])

    static let m_accelerometer_data = FITProfile.Message(165, "accelerometer_data", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "timestamp_ms", .base(.uint16), units: "ms"),
        FITProfile.Field(1, "sample_time_offset", .base(.uint16), array: true, units: "ms"),
        FITProfile.Field(2, "accel_x", .base(.uint16), array: true, units: "counts"),
        FITProfile.Field(3, "accel_y", .base(.uint16), array: true, units: "counts"),
        FITProfile.Field(4, "accel_z", .base(.uint16), array: true, units: "counts"),
        FITProfile.Field(5, "calibrated_accel_x", .base(.float32), array: true, units: "g"),
        FITProfile.Field(6, "calibrated_accel_y", .base(.float32), array: true, units: "g"),
        FITProfile.Field(7, "calibrated_accel_z", .base(.float32), array: true, units: "g"),
        FITProfile.Field(8, "compressed_calibrated_accel_x", .base(.sint16), array: true, units: "mG"),
        FITProfile.Field(9, "compressed_calibrated_accel_y", .base(.sint16), array: true, units: "mG"),
        FITProfile.Field(10, "compressed_calibrated_accel_z", .base(.sint16), array: true, units: "mG"),
    ])

    static let m_magnetometer_data = FITProfile.Message(208, "magnetometer_data", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "timestamp_ms", .base(.uint16), units: "ms"),
        FITProfile.Field(1, "sample_time_offset", .base(.uint16), array: true, units: "ms"),
        FITProfile.Field(2, "mag_x", .base(.uint16), array: true, units: "counts"),
        FITProfile.Field(3, "mag_y", .base(.uint16), array: true, units: "counts"),
        FITProfile.Field(4, "mag_z", .base(.uint16), array: true, units: "counts"),
        FITProfile.Field(5, "calibrated_mag_x", .base(.float32), array: true, units: "G"),
        FITProfile.Field(6, "calibrated_mag_y", .base(.float32), array: true, units: "G"),
        FITProfile.Field(7, "calibrated_mag_z", .base(.float32), array: true, units: "G"),
    ])

    static let m_barometer_data = FITProfile.Message(209, "barometer_data", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "timestamp_ms", .base(.uint16), units: "ms"),
        FITProfile.Field(1, "sample_time_offset", .base(.uint16), array: true, units: "ms"),
        FITProfile.Field(2, "baro_pres", .base(.uint32), array: true, units: "Pa"),
        FITProfile.Field(3, "enhanced_altitude", .base(.uint32), array: true, scale: 5, offset: 500, units: "m"),
    ])

    static let m_three_d_sensor_calibration = FITProfile.Message(167, "three_d_sensor_calibration", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "sensor_type", .enumeration(FITGarminTypes.t_sensor_type)),
        FITProfile.Field(1, "calibration_factor", .base(.uint32), subfields: [
            FITProfile.Subfield("accel_cal_factor", .base(.uint32), units: "g", references: [FITProfile.Reference(0, 0)]),
            FITProfile.Subfield("gyro_cal_factor", .base(.uint32), units: "deg/s", references: [FITProfile.Reference(0, 1)]),
        ]),
        FITProfile.Field(2, "calibration_divisor", .base(.uint32), units: "counts"),
        FITProfile.Field(3, "level_shift", .base(.uint32)),
        FITProfile.Field(4, "offset_cal", .base(.sint32), array: true),
        FITProfile.Field(5, "orientation_matrix", .base(.sint32), array: true, scale: 65535),
    ])

    static let m_one_d_sensor_calibration = FITProfile.Message(210, "one_d_sensor_calibration", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "sensor_type", .enumeration(FITGarminTypes.t_sensor_type)),
        FITProfile.Field(1, "calibration_factor", .base(.uint32), subfields: [
            FITProfile.Subfield("baro_cal_factor", .base(.uint32), units: "Pa", references: [FITProfile.Reference(0, 3)]),
        ]),
        FITProfile.Field(2, "calibration_divisor", .base(.uint32), units: "counts"),
        FITProfile.Field(3, "level_shift", .base(.uint32)),
        FITProfile.Field(4, "offset_cal", .base(.sint32)),
    ])

    static let m_video_frame = FITProfile.Message(169, "video_frame", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "timestamp_ms", .base(.uint16), units: "ms"),
        FITProfile.Field(1, "frame_number", .base(.uint32)),
    ])

    static let m_obdii_data = FITProfile.Message(174, "obdii_data", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "timestamp_ms", .base(.uint16), units: "ms"),
        FITProfile.Field(1, "time_offset", .base(.uint16), array: true, units: "ms"),
        FITProfile.Field(2, "pid", .base(.byte)),
        FITProfile.Field(3, "raw_data", .base(.byte), array: true),
        FITProfile.Field(4, "pid_data_size", .base(.uint8), array: true),
        FITProfile.Field(5, "system_time", .base(.uint32), array: true),
        FITProfile.Field(6, "start_timestamp", .dateTime),
        FITProfile.Field(7, "start_timestamp_ms", .base(.uint16), units: "ms"),
    ])

    static let m_nmea_sentence = FITProfile.Message(177, "nmea_sentence", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "timestamp_ms", .base(.uint16), units: "ms"),
        FITProfile.Field(1, "sentence", .base(.string)),
    ])

    static let m_aviation_attitude = FITProfile.Message(178, "aviation_attitude", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "timestamp_ms", .base(.uint16), units: "ms"),
        FITProfile.Field(1, "system_time", .base(.uint32), array: true, units: "ms"),
        FITProfile.Field(2, "pitch", .base(.sint16), array: true, scale: 10430.38, units: "radians"),
        FITProfile.Field(3, "roll", .base(.sint16), array: true, scale: 10430.38, units: "radians"),
        FITProfile.Field(4, "accel_lateral", .base(.sint16), array: true, scale: 100, units: "m/s^2"),
        FITProfile.Field(5, "accel_normal", .base(.sint16), array: true, scale: 100, units: "m/s^2"),
        FITProfile.Field(6, "turn_rate", .base(.sint16), array: true, scale: 1024, units: "radians/second"),
        FITProfile.Field(7, "stage", .enumeration(FITGarminTypes.t_attitude_stage), array: true),
        FITProfile.Field(8, "attitude_stage_complete", .base(.uint8), array: true, units: "%"),
        FITProfile.Field(9, "track", .base(.uint16), array: true, scale: 10430.38, units: "radians"),
        FITProfile.Field(10, "validity", .base(.uint16), array: true),
    ])

    static let m_video = FITProfile.Message(184, "video", [
        FITProfile.Field(0, "url", .base(.string)),
        FITProfile.Field(1, "hosting_provider", .base(.string)),
        FITProfile.Field(2, "duration", .base(.uint32), units: "ms"),
    ])

    static let m_video_title = FITProfile.Message(185, "video_title", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(0, "message_count", .base(.uint16)),
        FITProfile.Field(1, "text", .base(.string)),
    ])

    static let m_video_description = FITProfile.Message(186, "video_description", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(0, "message_count", .base(.uint16)),
        FITProfile.Field(1, "text", .base(.string)),
    ])

    static let m_video_clip = FITProfile.Message(187, "video_clip", [
        FITProfile.Field(0, "clip_number", .base(.uint16)),
        FITProfile.Field(1, "start_timestamp", .dateTime),
        FITProfile.Field(2, "start_timestamp_ms", .base(.uint16)),
        FITProfile.Field(3, "end_timestamp", .dateTime),
        FITProfile.Field(4, "end_timestamp_ms", .base(.uint16)),
        FITProfile.Field(6, "clip_start", .base(.uint32), units: "ms"),
        FITProfile.Field(7, "clip_end", .base(.uint32), units: "ms"),
    ])

    static let m_set = FITProfile.Message(225, "set", [
        FITProfile.Field(254, "timestamp", .dateTime),
        FITProfile.Field(0, "duration", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(3, "repetitions", .base(.uint16)),
        FITProfile.Field(4, "weight", .base(.uint16), scale: 16, units: "kg"),
        FITProfile.Field(5, "set_type", .enumeration(FITGarminTypes.t_set_type)),
        FITProfile.Field(6, "start_time", .dateTime),
        FITProfile.Field(7, "category", .enumeration(FITGarminTypes.t_exercise_category), array: true),
        FITProfile.Field(8, "category_subtype", .base(.uint16), array: true),
        FITProfile.Field(9, "weight_display_unit", .enumeration(FITGarminTypes.t_fit_base_unit)),
        FITProfile.Field(10, "message_index", .base(.uint16)),
        FITProfile.Field(11, "wkt_step_index", .base(.uint16)),
    ])

    static let m_jump = FITProfile.Message(285, "jump", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "distance", .base(.float32), units: "m"),
        FITProfile.Field(1, "height", .base(.float32), units: "m"),
        FITProfile.Field(2, "rotations", .base(.uint8)),
        FITProfile.Field(3, "hang_time", .base(.float32), units: "s"),
        FITProfile.Field(4, "score", .base(.float32)),
        FITProfile.Field(5, "position_lat", .base(.sint32), units: "semicircles"),
        FITProfile.Field(6, "position_long", .base(.sint32), units: "semicircles"),
        FITProfile.Field(7, "speed", .base(.uint16), scale: 1000, units: "m/s", components: [FITProfile.Component(8, bits: 16, scale: 1000, units: "m/s")]),
        FITProfile.Field(8, "enhanced_speed", .base(.uint32), scale: 1000, units: "m/s"),
    ])

    static let m_split = FITProfile.Message(312, "split", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "split_type", .enumeration(FITGarminTypes.t_split_type)),
        FITProfile.Field(1, "total_elapsed_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(2, "total_timer_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(3, "total_distance", .base(.uint32), scale: 100, units: "m"),
        FITProfile.Field(4, "avg_speed", .base(.uint32), scale: 1000, units: "m/s"),
        FITProfile.Field(9, "start_time", .dateTime),
        FITProfile.Field(11, "sport", .enumeration(FITGarminTypes.t_sport)),
        FITProfile.Field(12, "sub_sport", .enumeration(FITGarminTypes.t_sub_sport)),
        FITProfile.Field(13, "total_ascent", .base(.uint16), units: "m"),
        FITProfile.Field(14, "total_descent", .base(.uint16), units: "m"),
        FITProfile.Field(15, "avg_heart_rate", .base(.uint8), units: "bpm"),
        FITProfile.Field(16, "max_heart_rate", .base(.uint8), units: "bpm"),
        FITProfile.Field(17, "nec_lat", .base(.sint32), units: "semicircles"),
        FITProfile.Field(18, "nec_long", .base(.sint32), units: "semicircles"),
        FITProfile.Field(19, "swc_lat", .base(.sint32), units: "semicircles"),
        FITProfile.Field(20, "swc_long", .base(.sint32), units: "semicircles"),
        FITProfile.Field(21, "start_position_lat", .base(.sint32), units: "semicircles"),
        FITProfile.Field(22, "start_position_long", .base(.sint32), units: "semicircles"),
        FITProfile.Field(23, "end_position_lat", .base(.sint32), units: "semicircles"),
        FITProfile.Field(24, "end_position_long", .base(.sint32), units: "semicircles"),
        FITProfile.Field(25, "max_speed", .base(.uint32), scale: 1000, units: "m/s"),
        FITProfile.Field(26, "avg_vert_speed", .base(.sint32), scale: 1000, units: "m/s"),
        FITProfile.Field(27, "end_time", .dateTime),
        FITProfile.Field(28, "total_calories", .base(.uint32), units: "kcal"),
        FITProfile.Field(29, "avg_cadence", .base(.uint16), scale: 128, units: "rpm", subfields: [
            FITProfile.Subfield("avg_running_cadence", .base(.uint16), scale: 128, units: "strides/min", references: [FITProfile.Reference(11, 1)]),
            FITProfile.Subfield("avg_swimming_cadence", .base(.uint16), scale: 128, units: "strokes/min", references: [FITProfile.Reference(11, 5)]),
            FITProfile.Subfield("avg_paddlesport_cadence", .base(.uint16), scale: 128, units: "strokes/min", references: [FITProfile.Reference(11, 15), FITProfile.Reference(11, 37)]),
            FITProfile.Subfield("avg_push_cadence", .base(.uint16), units: "pushes/min", references: [FITProfile.Reference(11, 66), FITProfile.Reference(11, 65)]),
        ]),
        FITProfile.Field(30, "max_cadence", .base(.uint16), scale: 128, units: "rpm", subfields: [
            FITProfile.Subfield("max_running_cadence", .base(.uint16), scale: 128, units: "strides/min", references: [FITProfile.Reference(11, 1)]),
            FITProfile.Subfield("max_swimming_cadence", .base(.uint16), scale: 128, units: "strokes/min", references: [FITProfile.Reference(11, 5)]),
            FITProfile.Subfield("max_paddlesport_cadence", .base(.uint16), scale: 128, units: "strokes/min", references: [FITProfile.Reference(11, 15), FITProfile.Reference(11, 37)]),
            FITProfile.Subfield("max_push_cadence", .base(.uint16), units: "pushes/min", references: [FITProfile.Reference(11, 66), FITProfile.Reference(11, 65)]),
        ]),
        FITProfile.Field(31, "total_cycles", .base(.uint32), units: "cycles", subfields: [
            FITProfile.Subfield("total_strides", .base(.uint32), units: "strides", references: [FITProfile.Reference(11, 1), FITProfile.Reference(11, 11)]),
            FITProfile.Subfield("total_strokes", .base(.uint32), units: "strokes", references: [FITProfile.Reference(11, 2), FITProfile.Reference(11, 5), FITProfile.Reference(11, 15), FITProfile.Reference(11, 37)]),
            FITProfile.Subfield("total_reps", .base(.uint32), units: "reps", references: [FITProfile.Reference(11, 62)]),
            FITProfile.Subfield("total_pushes", .base(.uint32), units: "pushes", references: [FITProfile.Reference(11, 66), FITProfile.Reference(11, 65)]),
        ]),
        FITProfile.Field(32, "avg_temperature", .base(.sint8), units: "C"),
        FITProfile.Field(33, "max_temperature", .base(.sint8), units: "C"),
        FITProfile.Field(34, "min_temperature", .base(.sint8), units: "C"),
        FITProfile.Field(35, "avg_vertical_oscillation", .base(.uint16), scale: 10, units: "mm"),
        FITProfile.Field(36, "avg_vertical_ratio", .base(.uint16), scale: 100, units: "percent"),
        FITProfile.Field(37, "avg_stance_time", .base(.uint16), scale: 10, units: "ms"),
        FITProfile.Field(38, "avg_stance_time_balance", .base(.uint16), scale: 100, units: "percent"),
        FITProfile.Field(39, "avg_step_length", .base(.uint16), scale: 10, units: "mm"),
        FITProfile.Field(40, "avg_power", .base(.uint16), units: "watts"),
        FITProfile.Field(41, "max_power", .base(.uint16), units: "watts"),
        FITProfile.Field(42, "normalized_power", .base(.uint16), units: "watts"),
        FITProfile.Field(43, "left_right_balance", .base(.uint16)),
        FITProfile.Field(44, "time_standing", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(45, "avg_left_pco", .base(.sint8), units: "mm"),
        FITProfile.Field(46, "avg_right_pco", .base(.sint8), units: "mm"),
        FITProfile.Field(47, "avg_left_power_phase", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(48, "avg_left_power_phase_peak", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(49, "avg_right_power_phase", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(50, "avg_right_power_phase_peak", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(51, "avg_power_position", .base(.uint16), array: true, units: "watts"),
        FITProfile.Field(52, "max_power_position", .base(.uint16), array: true, units: "watts"),
        FITProfile.Field(53, "avg_left_torque_effectiveness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(54, "avg_right_torque_effectiveness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(55, "avg_left_pedal_smoothness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(56, "avg_right_pedal_smoothness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(57, "avg_combined_pedal_smoothness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(58, "avg_flow", .base(.float32), units: "Flow"),
        FITProfile.Field(59, "total_grit", .base(.float32), units: "kGrit"),
        FITProfile.Field(62, "swim_stroke", .enumeration(FITGarminTypes.t_swim_stroke)),
        FITProfile.Field(63, "num_active_lengths", .base(.uint16), units: "lengths"),
        FITProfile.Field(64, "avg_swolf", .base(.uint16)),
        FITProfile.Field(65, "avg_stroke_distance", .base(.uint16), scale: 100, units: "m"),
        FITProfile.Field(66, "avg_strokes_per_length", .base(.uint16), scale: 10, units: "strokes / length"),
        FITProfile.Field(67, "first_lap_index", .base(.uint16)),
        FITProfile.Field(68, "num_laps", .base(.uint16)),
        FITProfile.Field(69, "climb_grading_scale", .enumeration(FITGarminTypes.t_climb_grading_scale)),
        FITProfile.Field(70, "climb_grade_value", .base(.uint32), subfields: [
            FITProfile.Subfield("climb_grade_yds", .enumeration(FITGarminTypes.t_yds_grading_scale), references: [FITProfile.Reference(69, 0)]),
            FITProfile.Subfield("climb_grade_uiaa", .enumeration(FITGarminTypes.t_uiaa_grading_scale), references: [FITProfile.Reference(69, 1)]),
            FITProfile.Subfield("climb_grade_french", .enumeration(FITGarminTypes.t_french_grading_scale), references: [FITProfile.Reference(69, 2)]),
            FITProfile.Subfield("climb_grade_british_adjectival", .enumeration(FITGarminTypes.t_british_adjectival_grading_scale), references: [FITProfile.Reference(69, 3)]),
            FITProfile.Subfield("climb_grade_british_technical", .enumeration(FITGarminTypes.t_british_technical_grading_scale), references: [FITProfile.Reference(69, 4)]),
            FITProfile.Subfield("climb_grade_ewbank", .enumeration(FITGarminTypes.t_ewbank_grading_scale), references: [FITProfile.Reference(69, 5)]),
            FITProfile.Subfield("climb_grade_brazilian", .enumeration(FITGarminTypes.t_brazilian_grading_scale), references: [FITProfile.Reference(69, 6)]),
            FITProfile.Subfield("climb_grade_saxon", .enumeration(FITGarminTypes.t_saxon_grading_scale), references: [FITProfile.Reference(69, 7)]),
            FITProfile.Subfield("climb_grade_vermin", .enumeration(FITGarminTypes.t_vermin_grading_scale), references: [FITProfile.Reference(69, 8)]),
            FITProfile.Subfield("climb_grade_font", .enumeration(FITGarminTypes.t_font_grading_scale), references: [FITProfile.Reference(69, 9)]),
            FITProfile.Subfield("climb_grade_dankyu", .enumeration(FITGarminTypes.t_dankyu_grading_scale), references: [FITProfile.Reference(69, 10)]),
        ]),
        FITProfile.Field(71, "status", .enumeration(FITGarminTypes.t_split_status)),
        FITProfile.Field(72, "num_falls", .base(.uint16)),
        FITProfile.Field(73, "climb_send", .bool),
        FITProfile.Field(74, "start_elevation", .base(.uint32), scale: 5, offset: 500, units: "m"),
        FITProfile.Field(78, "active_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(79, "metabolic_calories", .base(.uint16), units: "kcal"),
        FITProfile.Field(80, "total_fractional_ascent", .base(.uint8), scale: 100, units: "m"),
        FITProfile.Field(81, "total_fractional_descent", .base(.uint8), scale: 100, units: "m"),
        FITProfile.Field(88, "avg_grade", .base(.sint16), scale: 100, units: "%"),
        FITProfile.Field(89, "max_grade", .base(.sint16), scale: 100, units: "%"),
        FITProfile.Field(90, "min_cadence", .base(.uint16), scale: 128, units: "rpm", subfields: [
            FITProfile.Subfield("min_running_cadence", .base(.uint16), scale: 128, units: "strides/min", references: [FITProfile.Reference(11, 1)]),
            FITProfile.Subfield("min_swimming_cadence", .base(.uint16), scale: 128, units: "strokes/min", references: [FITProfile.Reference(11, 5)]),
            FITProfile.Subfield("min_paddlesport_cadence", .base(.uint16), scale: 128, units: "strokes/min", references: [FITProfile.Reference(11, 15), FITProfile.Reference(11, 37)]),
            FITProfile.Subfield("min_push_cadence", .base(.uint16), units: "pushes/min", references: [FITProfile.Reference(11, 66), FITProfile.Reference(11, 65)]),
        ]),
        FITProfile.Field(93, "avg_grade_adjusted_speed", .base(.uint32), scale: 1000, units: "m/s"),
        FITProfile.Field(94, "avg_stress", .base(.uint16)),
        FITProfile.Field(99, "avg_vam", .base(.uint16), scale: 1000, units: "m/s"),
        FITProfile.Field(104, "jump_count", .base(.uint8)),
        FITProfile.Field(110, "total_moving_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(112, "dive_section_type", .enumeration(FITGarminTypes.t_dive_section_type)),
        FITProfile.Field(113, "avg_ascent_rate", .base(.uint32), scale: 1000, units: "m/s"),
        FITProfile.Field(114, "max_ascent_rate", .base(.uint32), scale: 1000, units: "m/s"),
        FITProfile.Field(115, "avg_descent_rate", .base(.uint32), scale: 1000, units: "m/s"),
        FITProfile.Field(116, "max_descent_rate", .base(.uint32), scale: 1000, units: "m/s"),
        FITProfile.Field(117, "total_ascent_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(118, "total_descent_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(119, "total_hang_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(120, "apnea_discipline", .enumeration(FITGarminTypes.t_apnea_discipline)),
        FITProfile.Field(121, "avg_depth", .base(.uint32), scale: 1000, units: "m"),
        FITProfile.Field(122, "max_depth", .base(.uint32), scale: 1000, units: "m"),
        FITProfile.Field(124, "min_heart_rate", .base(.uint8), units: "bpm"),
        FITProfile.Field(127, "surface_interval", .base(.uint32), units: "s"),
        FITProfile.Field(142, "total_fractional_cycles", .base(.uint8), scale: 128, units: "cycles"),
        FITProfile.Field(144, "avg_stance_time_percent", .base(.uint16), scale: 100, units: "percent"),
        FITProfile.Field(168, "total_anaerobic_training_effect", .base(.uint8), scale: 10),
        FITProfile.Field(169, "front_gear_shift_count", .base(.uint16)),
        FITProfile.Field(170, "rear_gear_shift_count", .base(.uint16)),
    ])

    static let m_split_summary = FITProfile.Message(313, "split_summary", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "split_type", .enumeration(FITGarminTypes.t_split_type)),
        FITProfile.Field(1, "sport", .enumeration(FITGarminTypes.t_sport)),
        FITProfile.Field(2, "sub_sport", .enumeration(FITGarminTypes.t_sub_sport)),
        FITProfile.Field(3, "num_splits", .base(.uint16)),
        FITProfile.Field(4, "total_timer_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(5, "total_distance", .base(.uint32), scale: 100, units: "m"),
        FITProfile.Field(6, "avg_speed", .base(.uint32), scale: 1000, units: "m/s"),
        FITProfile.Field(7, "max_speed", .base(.uint32), scale: 1000, units: "m/s"),
        FITProfile.Field(8, "total_ascent", .base(.uint16), units: "m"),
        FITProfile.Field(9, "total_descent", .base(.uint16), units: "m"),
        FITProfile.Field(10, "avg_heart_rate", .base(.uint8), units: "bpm"),
        FITProfile.Field(11, "max_heart_rate", .base(.uint8), units: "bpm"),
        FITProfile.Field(12, "avg_vert_speed", .base(.sint32), scale: 1000, units: "m/s"),
        FITProfile.Field(13, "total_calories", .base(.uint32), units: "kcal"),
        FITProfile.Field(14, "avg_cadence", .base(.uint16), scale: 128, units: "rpm", subfields: [
            FITProfile.Subfield("avg_running_cadence", .base(.uint16), scale: 128, units: "strides/min", references: [FITProfile.Reference(1, 1)]),
            FITProfile.Subfield("avg_swimming_cadence", .base(.uint16), scale: 128, units: "strokes/min", references: [FITProfile.Reference(1, 5)]),
            FITProfile.Subfield("avg_paddlesport_cadence", .base(.uint16), scale: 128, units: "strokes/min", references: [FITProfile.Reference(1, 15), FITProfile.Reference(1, 37)]),
            FITProfile.Subfield("avg_push_cadence", .base(.uint16), units: "pushes/min", references: [FITProfile.Reference(1, 66), FITProfile.Reference(1, 65)]),
        ]),
        FITProfile.Field(15, "max_cadence", .base(.uint16), scale: 128, units: "rpm", subfields: [
            FITProfile.Subfield("max_running_cadence", .base(.uint16), scale: 128, units: "strides/min", references: [FITProfile.Reference(1, 1)]),
            FITProfile.Subfield("max_swimming_cadence", .base(.uint16), scale: 128, units: "strokes/min", references: [FITProfile.Reference(1, 5)]),
            FITProfile.Subfield("max_paddlesport_cadence", .base(.uint16), scale: 128, units: "strokes/min", references: [FITProfile.Reference(1, 15), FITProfile.Reference(1, 37)]),
            FITProfile.Subfield("max_push_cadence", .base(.uint16), units: "pushes/min", references: [FITProfile.Reference(1, 66), FITProfile.Reference(1, 65)]),
        ]),
        FITProfile.Field(16, "total_cycles", .base(.uint32), units: "cycles", subfields: [
            FITProfile.Subfield("total_strides", .base(.uint32), units: "strides", references: [FITProfile.Reference(1, 1), FITProfile.Reference(1, 11)]),
            FITProfile.Subfield("total_strokes", .base(.uint32), units: "strokes", references: [FITProfile.Reference(1, 2), FITProfile.Reference(1, 5), FITProfile.Reference(1, 15), FITProfile.Reference(1, 37)]),
            FITProfile.Subfield("total_reps", .base(.uint32), units: "reps", references: [FITProfile.Reference(1, 62)]),
            FITProfile.Subfield("total_pushes", .base(.uint32), units: "pushes", references: [FITProfile.Reference(1, 66), FITProfile.Reference(1, 65)]),
        ]),
        FITProfile.Field(17, "avg_temperature", .base(.sint8), units: "C"),
        FITProfile.Field(18, "max_temperature", .base(.sint8), units: "C"),
        FITProfile.Field(19, "min_temperature", .base(.sint8), units: "C"),
        FITProfile.Field(20, "avg_vertical_oscillation", .base(.uint16), scale: 10, units: "mm"),
        FITProfile.Field(21, "avg_vertical_ratio", .base(.uint16), scale: 100, units: "percent"),
        FITProfile.Field(22, "avg_stance_time", .base(.uint16), scale: 10, units: "ms"),
        FITProfile.Field(23, "avg_stance_time_balance", .base(.uint16), scale: 100, units: "percent"),
        FITProfile.Field(24, "avg_step_length", .base(.uint16), scale: 10, units: "mm"),
        FITProfile.Field(25, "avg_power", .base(.uint16), units: "watts"),
        FITProfile.Field(26, "max_power", .base(.uint16), units: "watts"),
        FITProfile.Field(27, "normalized_power", .base(.uint16), units: "watts"),
        FITProfile.Field(28, "left_right_balance", .base(.uint16)),
        FITProfile.Field(29, "time_standing", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(30, "avg_left_pco", .base(.sint8), units: "mm"),
        FITProfile.Field(31, "avg_right_pco", .base(.sint8), units: "mm"),
        FITProfile.Field(32, "avg_left_power_phase", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(33, "avg_left_power_phase_peak", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(34, "avg_right_power_phase", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(35, "avg_right_power_phase_peak", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(36, "avg_power_position", .base(.uint16), array: true, units: "watts"),
        FITProfile.Field(37, "max_power_position", .base(.uint16), array: true, units: "watts"),
        FITProfile.Field(38, "avg_left_torque_effectiveness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(39, "avg_right_torque_effectiveness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(40, "avg_left_pedal_smoothness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(41, "avg_right_pedal_smoothness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(42, "avg_combined_pedal_smoothness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(43, "avg_flow", .base(.float32), units: "Flow"),
        FITProfile.Field(44, "total_grit", .base(.float32), units: "kGrit"),
        FITProfile.Field(47, "swim_stroke", .enumeration(FITGarminTypes.t_swim_stroke)),
        FITProfile.Field(48, "num_active_lengths", .base(.uint16), units: "lengths"),
        FITProfile.Field(49, "avg_swolf", .base(.uint16)),
        FITProfile.Field(50, "avg_stroke_distance", .base(.uint16), scale: 100, units: "m"),
        FITProfile.Field(51, "avg_strokes_per_length", .base(.uint16), scale: 10, units: "strokes / length"),
        FITProfile.Field(52, "avg_ascent", .base(.uint16), units: "m"),
        FITProfile.Field(53, "max_ascent", .base(.uint16), units: "m"),
        FITProfile.Field(54, "climb_grading_scale", .enumeration(FITGarminTypes.t_climb_grading_scale)),
        FITProfile.Field(55, "climb_max_grade_value", .base(.uint32), subfields: [
            FITProfile.Subfield("climb_max_grade_yds", .enumeration(FITGarminTypes.t_yds_grading_scale), references: [FITProfile.Reference(54, 0)]),
            FITProfile.Subfield("climb_max_grade_uiaa", .enumeration(FITGarminTypes.t_uiaa_grading_scale), references: [FITProfile.Reference(54, 1)]),
            FITProfile.Subfield("climb_max_grade_french", .enumeration(FITGarminTypes.t_french_grading_scale), references: [FITProfile.Reference(54, 2)]),
            FITProfile.Subfield("climb_max_grade_british_adjectival", .enumeration(FITGarminTypes.t_british_adjectival_grading_scale), references: [FITProfile.Reference(54, 3)]),
            FITProfile.Subfield("climb_max_grade_british_technical", .enumeration(FITGarminTypes.t_british_technical_grading_scale), references: [FITProfile.Reference(54, 4)]),
            FITProfile.Subfield("climb_max_grade_ewbank", .enumeration(FITGarminTypes.t_ewbank_grading_scale), references: [FITProfile.Reference(54, 5)]),
            FITProfile.Subfield("climb_max_grade_brazilian", .enumeration(FITGarminTypes.t_brazilian_grading_scale), references: [FITProfile.Reference(54, 6)]),
            FITProfile.Subfield("climb_max_grade_saxon", .enumeration(FITGarminTypes.t_saxon_grading_scale), references: [FITProfile.Reference(54, 7)]),
            FITProfile.Subfield("climb_max_grade_vermin", .enumeration(FITGarminTypes.t_vermin_grading_scale), references: [FITProfile.Reference(54, 8)]),
            FITProfile.Subfield("climb_max_grade_font", .enumeration(FITGarminTypes.t_font_grading_scale), references: [FITProfile.Reference(54, 9)]),
            FITProfile.Subfield("climb_max_grade_dankyu", .enumeration(FITGarminTypes.t_dankyu_grading_scale), references: [FITProfile.Reference(54, 10)]),
        ]),
        FITProfile.Field(56, "num_falls", .base(.uint16)),
        FITProfile.Field(58, "num_climbs_attempted", .base(.uint16)),
        FITProfile.Field(59, "num_climbs_completed", .base(.uint16)),
        FITProfile.Field(60, "max_distance", .base(.uint32), scale: 100, units: "m"),
        FITProfile.Field(64, "metabolic_calories", .base(.uint16), units: "kcal"),
        FITProfile.Field(65, "active_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(66, "total_fractional_ascent", .base(.uint8), scale: 100, units: "m"),
        FITProfile.Field(67, "total_fractional_descent", .base(.uint8), scale: 100, units: "m"),
        FITProfile.Field(68, "avg_fractional_ascent", .base(.uint8), scale: 100, units: "m"),
        FITProfile.Field(69, "max_fractional_ascent", .base(.uint8), scale: 100, units: "m"),
        FITProfile.Field(71, "avg_grade_adjusted_speed", .base(.uint32), scale: 1000, units: "m/s"),
        FITProfile.Field(72, "avg_stress", .base(.uint16)),
        FITProfile.Field(77, "total_moving_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(79, "start_time", .dateTime),
        FITProfile.Field(87, "min_heart_rate", .base(.uint8), units: "bpm"),
        FITProfile.Field(91, "avg_stance_time_percent", .base(.uint16), scale: 100, units: "percent"),
        FITProfile.Field(101, "max_total_timer_time", .base(.uint32), scale: 1000, units: "s"),
    ])

    static let m_climb_pro = FITProfile.Message(317, "climb_pro", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "position_lat", .base(.sint32), units: "semicircles"),
        FITProfile.Field(1, "position_long", .base(.sint32), units: "semicircles"),
        FITProfile.Field(2, "climb_pro_event", .enumeration(FITGarminTypes.t_climb_pro_event)),
        FITProfile.Field(3, "climb_number", .base(.uint16)),
        FITProfile.Field(4, "climb_category", .base(.uint8)),
        FITProfile.Field(5, "current_dist", .base(.float32), units: "m"),
    ])

    static let m_field_description = FITProfile.Message(206, "field_description", [
        FITProfile.Field(0, "developer_data_index", .base(.uint8)),
        FITProfile.Field(1, "field_definition_number", .base(.uint8)),
        FITProfile.Field(2, "fit_base_type_id", .enumeration(FITGarminTypes.t_fit_base_type)),
        FITProfile.Field(3, "field_name", .base(.string), array: true),
        FITProfile.Field(4, "array", .base(.uint8)),
        FITProfile.Field(5, "components", .base(.string)),
        FITProfile.Field(6, "scale", .base(.uint8)),
        FITProfile.Field(7, "offset", .base(.sint8)),
        FITProfile.Field(8, "units", .base(.string), array: true),
        FITProfile.Field(9, "bits", .base(.string)),
        FITProfile.Field(10, "accumulate", .base(.string)),
        FITProfile.Field(13, "fit_base_unit_id", .enumeration(FITGarminTypes.t_fit_base_unit)),
        FITProfile.Field(14, "native_mesg_num", .enumeration(FITGarminTypes.t_mesg_num)),
        FITProfile.Field(15, "native_field_num", .base(.uint8)),
    ])

    static let m_developer_data_id = FITProfile.Message(207, "developer_data_id", [
        FITProfile.Field(0, "developer_id", .base(.byte), array: true),
        FITProfile.Field(1, "application_id", .base(.byte), array: true),
        FITProfile.Field(2, "manufacturer_id", .enumeration(FITGarminTypes.t_manufacturer)),
        FITProfile.Field(3, "developer_data_index", .base(.uint8)),
        FITProfile.Field(4, "application_version", .base(.uint32)),
    ])

    static let m_course = FITProfile.Message(31, "course", [
        FITProfile.Field(4, "sport", .enumeration(FITGarminTypes.t_sport)),
        FITProfile.Field(5, "name", .base(.string)),
        FITProfile.Field(6, "capabilities", .base(.uint32z)),
        FITProfile.Field(7, "sub_sport", .enumeration(FITGarminTypes.t_sub_sport)),
    ])

    static let m_course_point = FITProfile.Message(32, "course_point", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(1, "timestamp", .dateTime),
        FITProfile.Field(2, "position_lat", .base(.sint32), units: "semicircles"),
        FITProfile.Field(3, "position_long", .base(.sint32), units: "semicircles"),
        FITProfile.Field(4, "distance", .base(.uint32), scale: 100, units: "m"),
        FITProfile.Field(5, "type", .enumeration(FITGarminTypes.t_course_point)),
        FITProfile.Field(6, "name", .base(.string)),
        FITProfile.Field(8, "favorite", .bool),
    ])

    static let m_segment_id = FITProfile.Message(148, "segment_id", [
        FITProfile.Field(0, "name", .base(.string)),
        FITProfile.Field(1, "uuid", .base(.string)),
        FITProfile.Field(2, "sport", .enumeration(FITGarminTypes.t_sport)),
        FITProfile.Field(3, "enabled", .bool),
        FITProfile.Field(4, "user_profile_primary_key", .base(.uint32)),
        FITProfile.Field(5, "device_id", .base(.uint32)),
        FITProfile.Field(6, "default_race_leader", .base(.uint8)),
        FITProfile.Field(7, "delete_status", .enumeration(FITGarminTypes.t_segment_delete_status)),
        FITProfile.Field(8, "selection_type", .enumeration(FITGarminTypes.t_segment_selection_type)),
    ])

    static let m_segment_leaderboard_entry = FITProfile.Message(149, "segment_leaderboard_entry", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(0, "name", .base(.string)),
        FITProfile.Field(1, "type", .enumeration(FITGarminTypes.t_segment_leaderboard_type)),
        FITProfile.Field(2, "group_primary_key", .base(.uint32)),
        FITProfile.Field(3, "activity_id", .base(.uint32)),
        FITProfile.Field(4, "segment_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(5, "activity_id_string", .base(.string)),
    ])

    static let m_segment_point = FITProfile.Message(150, "segment_point", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(1, "position_lat", .base(.sint32), units: "semicircles"),
        FITProfile.Field(2, "position_long", .base(.sint32), units: "semicircles"),
        FITProfile.Field(3, "distance", .base(.uint32), scale: 100, units: "m"),
        FITProfile.Field(4, "altitude", .base(.uint16), scale: 5, offset: 500, units: "m", components: [FITProfile.Component(6, bits: 16, scale: 5, offset: 500, units: "m")]),
        FITProfile.Field(5, "leader_time", .base(.uint32), array: true, scale: 1000, units: "s"),
        FITProfile.Field(6, "enhanced_altitude", .base(.uint32), scale: 5, offset: 500, units: "m"),
    ])

    static let m_segment_lap = FITProfile.Message(142, "segment_lap", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "event", .enumeration(FITGarminTypes.t_event)),
        FITProfile.Field(1, "event_type", .enumeration(FITGarminTypes.t_event_type)),
        FITProfile.Field(2, "start_time", .dateTime),
        FITProfile.Field(3, "start_position_lat", .base(.sint32), units: "semicircles"),
        FITProfile.Field(4, "start_position_long", .base(.sint32), units: "semicircles"),
        FITProfile.Field(5, "end_position_lat", .base(.sint32), units: "semicircles"),
        FITProfile.Field(6, "end_position_long", .base(.sint32), units: "semicircles"),
        FITProfile.Field(7, "total_elapsed_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(8, "total_timer_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(9, "total_distance", .base(.uint32), scale: 100, units: "m"),
        FITProfile.Field(10, "total_cycles", .base(.uint32), units: "cycles", subfields: [
            FITProfile.Subfield("total_strokes", .base(.uint32), units: "strokes", references: [FITProfile.Reference(23, 2)]),
        ]),
        FITProfile.Field(11, "total_calories", .base(.uint16), units: "kcal"),
        FITProfile.Field(12, "total_fat_calories", .base(.uint16), units: "kcal"),
        FITProfile.Field(13, "avg_speed", .base(.uint16), scale: 1000, units: "m/s"),
        FITProfile.Field(14, "max_speed", .base(.uint16), scale: 1000, units: "m/s"),
        FITProfile.Field(15, "avg_heart_rate", .base(.uint8), units: "bpm"),
        FITProfile.Field(16, "max_heart_rate", .base(.uint8), units: "bpm"),
        FITProfile.Field(17, "avg_cadence", .base(.uint8), units: "rpm"),
        FITProfile.Field(18, "max_cadence", .base(.uint8), units: "rpm"),
        FITProfile.Field(19, "avg_power", .base(.uint16), units: "watts"),
        FITProfile.Field(20, "max_power", .base(.uint16), units: "watts"),
        FITProfile.Field(21, "total_ascent", .base(.uint16), units: "m"),
        FITProfile.Field(22, "total_descent", .base(.uint16), units: "m"),
        FITProfile.Field(23, "sport", .enumeration(FITGarminTypes.t_sport)),
        FITProfile.Field(24, "event_group", .base(.uint8)),
        FITProfile.Field(25, "nec_lat", .base(.sint32), units: "semicircles"),
        FITProfile.Field(26, "nec_long", .base(.sint32), units: "semicircles"),
        FITProfile.Field(27, "swc_lat", .base(.sint32), units: "semicircles"),
        FITProfile.Field(28, "swc_long", .base(.sint32), units: "semicircles"),
        FITProfile.Field(29, "name", .base(.string)),
        FITProfile.Field(30, "normalized_power", .base(.uint16), units: "watts"),
        FITProfile.Field(31, "left_right_balance", .base(.uint16)),
        FITProfile.Field(32, "sub_sport", .enumeration(FITGarminTypes.t_sub_sport)),
        FITProfile.Field(33, "total_work", .base(.uint32), units: "J"),
        FITProfile.Field(34, "avg_altitude", .base(.uint16), scale: 5, offset: 500, units: "m", components: [FITProfile.Component(91, bits: 16, scale: 5, offset: 500, units: "m")]),
        FITProfile.Field(35, "max_altitude", .base(.uint16), scale: 5, offset: 500, units: "m", components: [FITProfile.Component(92, bits: 16, scale: 5, offset: 500, units: "m")]),
        FITProfile.Field(36, "gps_accuracy", .base(.uint8), units: "m"),
        FITProfile.Field(37, "avg_grade", .base(.sint16), scale: 100, units: "%"),
        FITProfile.Field(38, "avg_pos_grade", .base(.sint16), scale: 100, units: "%"),
        FITProfile.Field(39, "avg_neg_grade", .base(.sint16), scale: 100, units: "%"),
        FITProfile.Field(40, "max_pos_grade", .base(.sint16), scale: 100, units: "%"),
        FITProfile.Field(41, "max_neg_grade", .base(.sint16), scale: 100, units: "%"),
        FITProfile.Field(42, "avg_temperature", .base(.sint8), units: "C"),
        FITProfile.Field(43, "max_temperature", .base(.sint8), units: "C"),
        FITProfile.Field(44, "total_moving_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(45, "avg_pos_vertical_speed", .base(.sint16), scale: 1000, units: "m/s"),
        FITProfile.Field(46, "avg_neg_vertical_speed", .base(.sint16), scale: 1000, units: "m/s"),
        FITProfile.Field(47, "max_pos_vertical_speed", .base(.sint16), scale: 1000, units: "m/s"),
        FITProfile.Field(48, "max_neg_vertical_speed", .base(.sint16), scale: 1000, units: "m/s"),
        FITProfile.Field(49, "time_in_hr_zone", .base(.uint32), array: true, scale: 1000, units: "s"),
        FITProfile.Field(50, "time_in_speed_zone", .base(.uint32), array: true, scale: 1000, units: "s"),
        FITProfile.Field(51, "time_in_cadence_zone", .base(.uint32), array: true, scale: 1000, units: "s"),
        FITProfile.Field(52, "time_in_power_zone", .base(.uint32), array: true, scale: 1000, units: "s"),
        FITProfile.Field(53, "repetition_num", .base(.uint16)),
        FITProfile.Field(54, "min_altitude", .base(.uint16), scale: 5, offset: 500, units: "m", components: [FITProfile.Component(93, bits: 16, scale: 5, offset: 500, units: "m")]),
        FITProfile.Field(55, "min_heart_rate", .base(.uint8), units: "bpm"),
        FITProfile.Field(56, "active_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(57, "wkt_step_index", .base(.uint16)),
        FITProfile.Field(58, "sport_event", .enumeration(FITGarminTypes.t_sport_event)),
        FITProfile.Field(59, "avg_left_torque_effectiveness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(60, "avg_right_torque_effectiveness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(61, "avg_left_pedal_smoothness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(62, "avg_right_pedal_smoothness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(63, "avg_combined_pedal_smoothness", .base(.uint8), scale: 2, units: "percent"),
        FITProfile.Field(64, "status", .enumeration(FITGarminTypes.t_segment_lap_status)),
        FITProfile.Field(65, "uuid", .base(.string)),
        FITProfile.Field(66, "avg_fractional_cadence", .base(.uint8), scale: 128, units: "rpm"),
        FITProfile.Field(67, "max_fractional_cadence", .base(.uint8), scale: 128, units: "rpm"),
        FITProfile.Field(68, "total_fractional_cycles", .base(.uint8), scale: 128, units: "cycles"),
        FITProfile.Field(69, "front_gear_shift_count", .base(.uint16)),
        FITProfile.Field(70, "rear_gear_shift_count", .base(.uint16)),
        FITProfile.Field(71, "time_standing", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(72, "stand_count", .base(.uint16)),
        FITProfile.Field(73, "avg_left_pco", .base(.sint8), units: "mm"),
        FITProfile.Field(74, "avg_right_pco", .base(.sint8), units: "mm"),
        FITProfile.Field(75, "avg_left_power_phase", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(76, "avg_left_power_phase_peak", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(77, "avg_right_power_phase", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(78, "avg_right_power_phase_peak", .base(.uint8), array: true, scale: 0.7111111, units: "degrees"),
        FITProfile.Field(79, "avg_power_position", .base(.uint16), array: true, units: "watts"),
        FITProfile.Field(80, "max_power_position", .base(.uint16), array: true, units: "watts"),
        FITProfile.Field(81, "avg_cadence_position", .base(.uint8), array: true, units: "rpm"),
        FITProfile.Field(82, "max_cadence_position", .base(.uint8), array: true, units: "rpm"),
        FITProfile.Field(83, "manufacturer", .enumeration(FITGarminTypes.t_manufacturer)),
        FITProfile.Field(84, "total_grit", .base(.float32), units: "kGrit"),
        FITProfile.Field(85, "total_flow", .base(.float32), units: "Flow"),
        FITProfile.Field(86, "avg_grit", .base(.float32), units: "kGrit"),
        FITProfile.Field(87, "avg_flow", .base(.float32), units: "Flow"),
        FITProfile.Field(88, "metabolic_calories", .base(.uint16), units: "kcal"),
        FITProfile.Field(89, "total_fractional_ascent", .base(.uint8), scale: 100, units: "m"),
        FITProfile.Field(90, "total_fractional_descent", .base(.uint8), scale: 100, units: "m"),
        FITProfile.Field(91, "enhanced_avg_altitude", .base(.uint32), scale: 5, offset: 500, units: "m"),
        FITProfile.Field(92, "enhanced_max_altitude", .base(.uint32), scale: 5, offset: 500, units: "m"),
        FITProfile.Field(93, "enhanced_min_altitude", .base(.uint32), scale: 5, offset: 500, units: "m"),
    ])

    static let m_segment_file = FITProfile.Message(151, "segment_file", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(1, "file_uuid", .base(.string)),
        FITProfile.Field(3, "enabled", .bool),
        FITProfile.Field(4, "user_profile_primary_key", .base(.uint32)),
        FITProfile.Field(7, "leader_type", .enumeration(FITGarminTypes.t_segment_leaderboard_type), array: true),
        FITProfile.Field(8, "leader_group_primary_key", .base(.uint32), array: true),
        FITProfile.Field(9, "leader_activity_id", .base(.uint32), array: true),
        FITProfile.Field(10, "leader_activity_id_string", .base(.string), array: true),
        FITProfile.Field(11, "default_race_leader", .base(.uint8)),
    ])

    static let m_workout = FITProfile.Message(26, "workout", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(4, "sport", .enumeration(FITGarminTypes.t_sport)),
        FITProfile.Field(5, "capabilities", .base(.uint32z)),
        FITProfile.Field(6, "num_valid_steps", .base(.uint16)),
        FITProfile.Field(8, "wkt_name", .base(.string)),
        FITProfile.Field(11, "sub_sport", .enumeration(FITGarminTypes.t_sub_sport)),
        FITProfile.Field(14, "pool_length", .base(.uint16), scale: 100, units: "m"),
        FITProfile.Field(15, "pool_length_unit", .enumeration(FITGarminTypes.t_display_measure)),
        FITProfile.Field(17, "wkt_description", .base(.string)),
    ])

    static let m_workout_session = FITProfile.Message(158, "workout_session", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(0, "sport", .enumeration(FITGarminTypes.t_sport)),
        FITProfile.Field(1, "sub_sport", .enumeration(FITGarminTypes.t_sub_sport)),
        FITProfile.Field(2, "num_valid_steps", .base(.uint16)),
        FITProfile.Field(3, "first_step_index", .base(.uint16)),
        FITProfile.Field(4, "pool_length", .base(.uint16), scale: 100, units: "m"),
        FITProfile.Field(5, "pool_length_unit", .enumeration(FITGarminTypes.t_display_measure)),
    ])

    static let m_workout_step = FITProfile.Message(27, "workout_step", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(0, "wkt_step_name", .base(.string)),
        FITProfile.Field(1, "duration_type", .enumeration(FITGarminTypes.t_wkt_step_duration)),
        FITProfile.Field(2, "duration_value", .base(.uint32), subfields: [
            FITProfile.Subfield("duration_time", .base(.uint32), scale: 1000, units: "s", references: [FITProfile.Reference(1, 0), FITProfile.Reference(1, 28)]),
            FITProfile.Subfield("duration_distance", .base(.uint32), scale: 100, units: "m", references: [FITProfile.Reference(1, 1)]),
            FITProfile.Subfield("duration_hr", .base(.uint32), units: "% or bpm", references: [FITProfile.Reference(1, 2), FITProfile.Reference(1, 3)]),
            FITProfile.Subfield("duration_calories", .base(.uint32), units: "calories", references: [FITProfile.Reference(1, 4)]),
            FITProfile.Subfield("duration_step", .base(.uint32), references: [FITProfile.Reference(1, 6), FITProfile.Reference(1, 7), FITProfile.Reference(1, 8), FITProfile.Reference(1, 9), FITProfile.Reference(1, 10), FITProfile.Reference(1, 11), FITProfile.Reference(1, 12), FITProfile.Reference(1, 13)]),
            FITProfile.Subfield("duration_power", .base(.uint32), units: "% or watts", references: [FITProfile.Reference(1, 14), FITProfile.Reference(1, 15)]),
            FITProfile.Subfield("duration_reps", .base(.uint32), references: [FITProfile.Reference(1, 29)]),
        ]),
        FITProfile.Field(3, "target_type", .enumeration(FITGarminTypes.t_wkt_step_target)),
        FITProfile.Field(4, "target_value", .base(.uint32), subfields: [
            FITProfile.Subfield("target_speed_zone", .base(.uint32), references: [FITProfile.Reference(3, 0)]),
            FITProfile.Subfield("target_hr_zone", .base(.uint32), references: [FITProfile.Reference(3, 1)]),
            FITProfile.Subfield("target_cadence_zone", .base(.uint32), references: [FITProfile.Reference(3, 3)]),
            FITProfile.Subfield("target_power_zone", .base(.uint32), references: [FITProfile.Reference(3, 4)]),
            FITProfile.Subfield("repeat_steps", .base(.uint32), references: [FITProfile.Reference(1, 6)]),
            FITProfile.Subfield("repeat_time", .base(.uint32), scale: 1000, units: "s", references: [FITProfile.Reference(1, 7)]),
            FITProfile.Subfield("repeat_distance", .base(.uint32), scale: 100, units: "m", references: [FITProfile.Reference(1, 8)]),
            FITProfile.Subfield("repeat_calories", .base(.uint32), units: "calories", references: [FITProfile.Reference(1, 9)]),
            FITProfile.Subfield("repeat_hr", .base(.uint32), units: "% or bpm", references: [FITProfile.Reference(1, 10), FITProfile.Reference(1, 11)]),
            FITProfile.Subfield("repeat_power", .base(.uint32), units: "% or watts", references: [FITProfile.Reference(1, 12), FITProfile.Reference(1, 13)]),
            FITProfile.Subfield("target_stroke_type", .enumeration(FITGarminTypes.t_swim_stroke), references: [FITProfile.Reference(3, 11)]),
        ]),
        FITProfile.Field(5, "custom_target_value_low", .base(.uint32), subfields: [
            FITProfile.Subfield("custom_target_speed_low", .base(.uint32), scale: 1000, units: "m/s", references: [FITProfile.Reference(3, 0)]),
            FITProfile.Subfield("custom_target_heart_rate_low", .base(.uint32), units: "% or bpm", references: [FITProfile.Reference(3, 1)]),
            FITProfile.Subfield("custom_target_cadence_low", .base(.uint32), units: "rpm", references: [FITProfile.Reference(3, 3)]),
            FITProfile.Subfield("custom_target_power_low", .base(.uint32), units: "% or watts", references: [FITProfile.Reference(3, 4)]),
        ]),
        FITProfile.Field(6, "custom_target_value_high", .base(.uint32), subfields: [
            FITProfile.Subfield("custom_target_speed_high", .base(.uint32), scale: 1000, units: "m/s", references: [FITProfile.Reference(3, 0)]),
            FITProfile.Subfield("custom_target_heart_rate_high", .base(.uint32), units: "% or bpm", references: [FITProfile.Reference(3, 1)]),
            FITProfile.Subfield("custom_target_cadence_high", .base(.uint32), units: "rpm", references: [FITProfile.Reference(3, 3)]),
            FITProfile.Subfield("custom_target_power_high", .base(.uint32), units: "% or watts", references: [FITProfile.Reference(3, 4)]),
        ]),
        FITProfile.Field(7, "intensity", .enumeration(FITGarminTypes.t_intensity)),
        FITProfile.Field(8, "notes", .base(.string)),
        FITProfile.Field(9, "equipment", .enumeration(FITGarminTypes.t_workout_equipment)),
        FITProfile.Field(10, "exercise_category", .enumeration(FITGarminTypes.t_exercise_category)),
        FITProfile.Field(11, "exercise_name", .base(.uint16)),
        FITProfile.Field(12, "exercise_weight", .base(.uint16), scale: 100, units: "kg"),
        FITProfile.Field(13, "weight_display_unit", .enumeration(FITGarminTypes.t_fit_base_unit)),
        FITProfile.Field(19, "secondary_target_type", .enumeration(FITGarminTypes.t_wkt_step_target)),
        FITProfile.Field(20, "secondary_target_value", .base(.uint32), subfields: [
            FITProfile.Subfield("secondary_target_speed_zone", .base(.uint32), references: [FITProfile.Reference(19, 0)]),
            FITProfile.Subfield("secondary_target_hr_zone", .base(.uint32), references: [FITProfile.Reference(19, 1)]),
            FITProfile.Subfield("secondary_target_cadence_zone", .base(.uint32), references: [FITProfile.Reference(19, 3)]),
            FITProfile.Subfield("secondary_target_power_zone", .base(.uint32), references: [FITProfile.Reference(19, 4)]),
            FITProfile.Subfield("secondary_target_stroke_type", .enumeration(FITGarminTypes.t_swim_stroke), references: [FITProfile.Reference(19, 11)]),
        ]),
        FITProfile.Field(21, "secondary_custom_target_value_low", .base(.uint32), subfields: [
            FITProfile.Subfield("secondary_custom_target_speed_low", .base(.uint32), scale: 1000, units: "m/s", references: [FITProfile.Reference(19, 0)]),
            FITProfile.Subfield("secondary_custom_target_heart_rate_low", .base(.uint32), units: "% or bpm", references: [FITProfile.Reference(19, 1)]),
            FITProfile.Subfield("secondary_custom_target_cadence_low", .base(.uint32), units: "rpm", references: [FITProfile.Reference(19, 3)]),
            FITProfile.Subfield("secondary_custom_target_power_low", .base(.uint32), units: "% or watts", references: [FITProfile.Reference(19, 4)]),
        ]),
        FITProfile.Field(22, "secondary_custom_target_value_high", .base(.uint32), subfields: [
            FITProfile.Subfield("secondary_custom_target_speed_high", .base(.uint32), scale: 1000, units: "m/s", references: [FITProfile.Reference(19, 0)]),
            FITProfile.Subfield("secondary_custom_target_heart_rate_high", .base(.uint32), units: "% or bpm", references: [FITProfile.Reference(19, 1)]),
            FITProfile.Subfield("secondary_custom_target_cadence_high", .base(.uint32), units: "rpm", references: [FITProfile.Reference(19, 3)]),
            FITProfile.Subfield("secondary_custom_target_power_high", .base(.uint32), units: "% or watts", references: [FITProfile.Reference(19, 4)]),
        ]),
    ])

    static let m_exercise_title = FITProfile.Message(264, "exercise_title", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(0, "exercise_category", .enumeration(FITGarminTypes.t_exercise_category)),
        FITProfile.Field(1, "exercise_name", .base(.uint16)),
        FITProfile.Field(2, "wkt_step_name", .base(.string), array: true),
    ])

    static let m_schedule = FITProfile.Message(28, "schedule", [
        FITProfile.Field(0, "manufacturer", .enumeration(FITGarminTypes.t_manufacturer)),
        FITProfile.Field(1, "product", .base(.uint16), subfields: [
            FITProfile.Subfield("favero_product", .enumeration(FITGarminTypes.t_favero_product), references: [FITProfile.Reference(0, 263)]),
            FITProfile.Subfield("garmin_product", .enumeration(FITGarminTypes.t_garmin_product), references: [FITProfile.Reference(0, 1), FITProfile.Reference(0, 15), FITProfile.Reference(0, 13), FITProfile.Reference(0, 89)]),
        ]),
        FITProfile.Field(2, "serial_number", .base(.uint32z)),
        FITProfile.Field(3, "time_created", .dateTime),
        FITProfile.Field(4, "completed", .bool),
        FITProfile.Field(5, "type", .enumeration(FITGarminTypes.t_schedule)),
        FITProfile.Field(6, "scheduled_time", .localDateTime),
    ])

    static let m_totals = FITProfile.Message(33, "totals", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "timer_time", .base(.uint32), units: "s"),
        FITProfile.Field(1, "distance", .base(.uint32), units: "m"),
        FITProfile.Field(2, "calories", .base(.uint32), units: "kcal"),
        FITProfile.Field(3, "sport", .enumeration(FITGarminTypes.t_sport)),
        FITProfile.Field(4, "elapsed_time", .base(.uint32), units: "s"),
        FITProfile.Field(5, "sessions", .base(.uint16)),
        FITProfile.Field(6, "active_time", .base(.uint32), units: "s"),
        FITProfile.Field(9, "sport_index", .base(.uint8)),
    ])

    static let m_weight_scale = FITProfile.Message(30, "weight_scale", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "weight", .enumeration(FITGarminTypes.t_weight), scale: 100, units: "kg"),
        FITProfile.Field(1, "percent_fat", .base(.uint16), scale: 100, units: "%"),
        FITProfile.Field(2, "percent_hydration", .base(.uint16), scale: 100, units: "%"),
        FITProfile.Field(3, "visceral_fat_mass", .base(.uint16), scale: 100, units: "kg"),
        FITProfile.Field(4, "bone_mass", .base(.uint16), scale: 100, units: "kg"),
        FITProfile.Field(5, "muscle_mass", .base(.uint16), scale: 100, units: "kg"),
        FITProfile.Field(7, "basal_met", .base(.uint16), scale: 4, units: "kcal/day"),
        FITProfile.Field(8, "physique_rating", .base(.uint8)),
        FITProfile.Field(9, "active_met", .base(.uint16), scale: 4, units: "kcal/day"),
        FITProfile.Field(10, "metabolic_age", .base(.uint8), units: "years"),
        FITProfile.Field(11, "visceral_fat_rating", .base(.uint8)),
        FITProfile.Field(12, "user_profile_index", .base(.uint16)),
        FITProfile.Field(13, "bmi", .base(.uint16), scale: 10, units: "kg/m^2"),
    ])

    static let m_blood_pressure = FITProfile.Message(51, "blood_pressure", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "systolic_pressure", .base(.uint16), units: "mmHg"),
        FITProfile.Field(1, "diastolic_pressure", .base(.uint16), units: "mmHg"),
        FITProfile.Field(2, "mean_arterial_pressure", .base(.uint16), units: "mmHg"),
        FITProfile.Field(3, "map_3_sample_mean", .base(.uint16), units: "mmHg"),
        FITProfile.Field(4, "map_morning_values", .base(.uint16), units: "mmHg"),
        FITProfile.Field(5, "map_evening_values", .base(.uint16), units: "mmHg"),
        FITProfile.Field(6, "heart_rate", .base(.uint8), units: "bpm"),
        FITProfile.Field(7, "heart_rate_type", .enumeration(FITGarminTypes.t_hr_type)),
        FITProfile.Field(8, "status", .enumeration(FITGarminTypes.t_bp_status)),
        FITProfile.Field(9, "user_profile_index", .base(.uint16)),
    ])

    static let m_monitoring_info = FITProfile.Message(103, "monitoring_info", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "local_timestamp", .localDateTime, units: "s"),
        FITProfile.Field(1, "activity_type", .enumeration(FITGarminTypes.t_activity_type), array: true),
        FITProfile.Field(3, "cycles_to_distance", .base(.uint16), array: true, scale: 5000, units: "m/cycle"),
        FITProfile.Field(4, "cycles_to_calories", .base(.uint16), array: true, scale: 5000, units: "kcal/cycle"),
        FITProfile.Field(5, "resting_metabolic_rate", .base(.uint16), units: "kcal / day"),
    ])

    static let m_monitoring = FITProfile.Message(55, "monitoring", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "device_index", .enumeration(FITGarminTypes.t_device_index)),
        FITProfile.Field(1, "calories", .base(.uint16), units: "kcal"),
        FITProfile.Field(2, "distance", .base(.uint32), scale: 100, units: "m"),
        FITProfile.Field(3, "cycles", .base(.uint32), scale: 2, units: "cycles", subfields: [
            FITProfile.Subfield("steps", .base(.uint32), units: "steps", references: [FITProfile.Reference(5, 6), FITProfile.Reference(5, 1)]),
            FITProfile.Subfield("strokes", .base(.uint32), scale: 2, units: "strokes", references: [FITProfile.Reference(5, 2), FITProfile.Reference(5, 5)]),
        ]),
        FITProfile.Field(4, "active_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(5, "activity_type", .enumeration(FITGarminTypes.t_activity_type)),
        FITProfile.Field(6, "activity_subtype", .enumeration(FITGarminTypes.t_activity_subtype)),
        FITProfile.Field(7, "activity_level", .enumeration(FITGarminTypes.t_activity_level)),
        FITProfile.Field(8, "distance_16", .base(.uint16), units: "100 * m"),
        FITProfile.Field(9, "cycles_16", .base(.uint16), units: "2 * cycles (steps)"),
        FITProfile.Field(10, "active_time_16", .base(.uint16), units: "s"),
        FITProfile.Field(11, "local_timestamp", .localDateTime),
        FITProfile.Field(12, "temperature", .base(.sint16), scale: 100, units: "C"),
        FITProfile.Field(14, "temperature_min", .base(.sint16), scale: 100, units: "C"),
        FITProfile.Field(15, "temperature_max", .base(.sint16), scale: 100, units: "C"),
        FITProfile.Field(16, "activity_time", .base(.uint16), array: true, units: "minutes"),
        FITProfile.Field(19, "active_calories", .base(.uint16), units: "kcal"),
        FITProfile.Field(24, "current_activity_type_intensity", .base(.byte), components: [FITProfile.Component(5, bits: 5), FITProfile.Component(28, bits: 3)]),
        FITProfile.Field(25, "timestamp_min_8", .base(.uint8), units: "min"),
        FITProfile.Field(26, "timestamp_16", .base(.uint16), units: "s"),
        FITProfile.Field(27, "heart_rate", .base(.uint8), units: "bpm"),
        FITProfile.Field(28, "intensity", .base(.uint8), scale: 10),
        FITProfile.Field(29, "duration_min", .base(.uint16), units: "min"),
        FITProfile.Field(30, "duration", .base(.uint32), units: "s"),
        FITProfile.Field(31, "ascent", .base(.uint32), scale: 1000, units: "m"),
        FITProfile.Field(32, "descent", .base(.uint32), scale: 1000, units: "m"),
        FITProfile.Field(33, "moderate_activity_minutes", .base(.uint16), units: "minutes"),
        FITProfile.Field(34, "vigorous_activity_minutes", .base(.uint16), units: "minutes"),
        FITProfile.Field(41, "pushes", .base(.uint32)),
    ])

    static let m_monitoring_hr_data = FITProfile.Message(211, "monitoring_hr_data", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "resting_heart_rate", .base(.uint8), units: "bpm"),
        FITProfile.Field(1, "current_day_resting_heart_rate", .base(.uint8), units: "bpm"),
    ])

    static let m_spo2_data = FITProfile.Message(269, "spo2_data", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "reading_spo2", .base(.uint8), units: "percent"),
        FITProfile.Field(1, "reading_confidence", .base(.uint8)),
        FITProfile.Field(2, "mode", .enumeration(FITGarminTypes.t_spo2_measurement_type)),
    ])

    static let m_hr = FITProfile.Message(132, "hr", [
        FITProfile.Field(253, "timestamp", .dateTime),
        FITProfile.Field(0, "fractional_timestamp", .base(.uint16), scale: 32768, units: "s"),
        FITProfile.Field(1, "time256", .base(.uint8), scale: 256, units: "s", components: [FITProfile.Component(0, bits: 8, scale: 256, units: "s")]),
        FITProfile.Field(6, "filtered_bpm", .base(.uint8), array: true, units: "bpm"),
        FITProfile.Field(9, "event_timestamp", .base(.uint32), array: true, scale: 1024, units: "s"),
        FITProfile.Field(10, "event_timestamp_12", .base(.byte), array: true, components: [FITProfile.Component(9, bits: 12, scale: 1024, units: "s", accumulate: true), FITProfile.Component(9, bits: 12, scale: 1024, accumulate: true), FITProfile.Component(9, bits: 12, scale: 1024, accumulate: true), FITProfile.Component(9, bits: 12, scale: 1024, accumulate: true), FITProfile.Component(9, bits: 12, scale: 1024, accumulate: true), FITProfile.Component(9, bits: 12, scale: 1024, accumulate: true), FITProfile.Component(9, bits: 12, scale: 1024, accumulate: true), FITProfile.Component(9, bits: 12, scale: 1024, accumulate: true), FITProfile.Component(9, bits: 12, scale: 1024, accumulate: true), FITProfile.Component(9, bits: 12, scale: 1024, accumulate: true)]),
    ])

    static let m_stress_level = FITProfile.Message(227, "stress_level", [
        FITProfile.Field(0, "stress_level_value", .base(.sint16)),
        FITProfile.Field(1, "stress_level_time", .dateTime, units: "s"),
    ])

    static let m_max_met_data = FITProfile.Message(229, "max_met_data", [
        FITProfile.Field(0, "update_time", .dateTime),
        FITProfile.Field(2, "vo2_max", .base(.uint16), scale: 10, units: "mL/kg/min"),
        FITProfile.Field(5, "sport", .enumeration(FITGarminTypes.t_sport)),
        FITProfile.Field(6, "sub_sport", .enumeration(FITGarminTypes.t_sub_sport)),
        FITProfile.Field(8, "max_met_category", .enumeration(FITGarminTypes.t_max_met_category)),
        FITProfile.Field(9, "calibrated_data", .bool),
        FITProfile.Field(12, "hr_source", .enumeration(FITGarminTypes.t_max_met_heart_rate_source)),
        FITProfile.Field(13, "speed_source", .enumeration(FITGarminTypes.t_max_met_speed_source)),
    ])

    static let m_hsa_body_battery_data = FITProfile.Message(314, "hsa_body_battery_data", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "processing_interval", .base(.uint16), units: "s"),
        FITProfile.Field(1, "level", .base(.sint8), array: true, units: "percent"),
        FITProfile.Field(2, "charged", .base(.sint16), array: true),
        FITProfile.Field(3, "uncharged", .base(.sint16), array: true),
    ])

    static let m_hsa_event = FITProfile.Message(315, "hsa_event", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "event_id", .base(.uint8)),
    ])

    static let m_hsa_accelerometer_data = FITProfile.Message(302, "hsa_accelerometer_data", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "timestamp_ms", .base(.uint16), units: "ms"),
        FITProfile.Field(1, "sampling_interval", .base(.uint16), units: "ms"),
        FITProfile.Field(2, "accel_x", .base(.sint16), array: true, scale: 1.024, units: "mG"),
        FITProfile.Field(3, "accel_y", .base(.sint16), array: true, scale: 1.024, units: "mG"),
        FITProfile.Field(4, "accel_z", .base(.sint16), array: true, scale: 1.024, units: "mG"),
        FITProfile.Field(5, "timestamp_32k", .base(.uint32)),
    ])

    static let m_hsa_gyroscope_data = FITProfile.Message(376, "hsa_gyroscope_data", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "timestamp_ms", .base(.uint16), units: "ms"),
        FITProfile.Field(1, "sampling_interval", .base(.uint16), units: "1/32768 s"),
        FITProfile.Field(2, "gyro_x", .base(.sint16), array: true, scale: 28.57143, units: "deg/s"),
        FITProfile.Field(3, "gyro_y", .base(.sint16), array: true, scale: 28.57143, units: "deg/s"),
        FITProfile.Field(4, "gyro_z", .base(.sint16), array: true, scale: 28.57143, units: "deg/s"),
        FITProfile.Field(5, "timestamp_32k", .base(.uint32), units: "1/32768 s"),
    ])

    static let m_hsa_step_data = FITProfile.Message(304, "hsa_step_data", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "processing_interval", .base(.uint16), units: "s"),
        FITProfile.Field(1, "steps", .base(.uint32), array: true, units: "steps"),
    ])

    static let m_hsa_spo2_data = FITProfile.Message(305, "hsa_spo2_data", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "processing_interval", .base(.uint16), units: "s"),
        FITProfile.Field(1, "reading_spo2", .base(.uint8), array: true, units: "percent"),
        FITProfile.Field(2, "confidence", .base(.uint8), array: true),
    ])

    static let m_hsa_stress_data = FITProfile.Message(306, "hsa_stress_data", [
        FITProfile.Field(253, "timestamp", .dateTime),
        FITProfile.Field(0, "processing_interval", .base(.uint16), units: "s"),
        FITProfile.Field(1, "stress_level", .base(.sint8), array: true, units: "s"),
    ])

    static let m_hsa_respiration_data = FITProfile.Message(307, "hsa_respiration_data", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "processing_interval", .base(.uint16), units: "s"),
        FITProfile.Field(1, "respiration_rate", .base(.sint16), array: true, scale: 100, units: "breaths/min"),
    ])

    static let m_hsa_heart_rate_data = FITProfile.Message(308, "hsa_heart_rate_data", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "processing_interval", .base(.uint16), units: "s"),
        FITProfile.Field(1, "status", .base(.uint8)),
        FITProfile.Field(2, "heart_rate", .base(.uint8), array: true, units: "bpm"),
    ])

    static let m_hsa_configuration_data = FITProfile.Message(389, "hsa_configuration_data", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "data", .base(.byte), array: true),
        FITProfile.Field(1, "data_size", .base(.uint8)),
    ])

    static let m_hsa_wrist_temperature_data = FITProfile.Message(409, "hsa_wrist_temperature_data", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "processing_interval", .base(.uint16), units: "s"),
        FITProfile.Field(1, "value", .base(.uint16), array: true, scale: 1000, units: "C"),
    ])

    static let m_memo_glob = FITProfile.Message(145, "memo_glob", [
        FITProfile.Field(250, "part_index", .base(.uint32)),
        FITProfile.Field(0, "memo", .base(.byte), array: true),
        FITProfile.Field(1, "mesg_num", .enumeration(FITGarminTypes.t_mesg_num)),
        FITProfile.Field(2, "parent_index", .base(.uint16)),
        FITProfile.Field(3, "field_num", .base(.uint8)),
        FITProfile.Field(4, "data", .base(.uint8z), array: true),
    ])

    static let m_sleep_level = FITProfile.Message(275, "sleep_level", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "sleep_level", .enumeration(FITGarminTypes.t_sleep_level)),
    ])

    static let m_ant_channel_id = FITProfile.Message(82, "ant_channel_id", [
        FITProfile.Field(0, "channel_number", .base(.uint8)),
        FITProfile.Field(1, "device_type", .base(.uint8z)),
        FITProfile.Field(2, "device_number", .base(.uint16z)),
        FITProfile.Field(3, "transmission_type", .base(.uint8z)),
        FITProfile.Field(4, "device_index", .enumeration(FITGarminTypes.t_device_index)),
    ])

    static let m_ant_rx = FITProfile.Message(80, "ant_rx", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "fractional_timestamp", .base(.uint16), scale: 32768, units: "s"),
        FITProfile.Field(1, "mesg_id", .base(.byte)),
        FITProfile.Field(2, "mesg_data", .base(.byte), array: true, components: [FITProfile.Component(3, bits: 8), FITProfile.Component(4, bits: 8), FITProfile.Component(4, bits: 8), FITProfile.Component(4, bits: 8), FITProfile.Component(4, bits: 8), FITProfile.Component(4, bits: 8), FITProfile.Component(4, bits: 8), FITProfile.Component(4, bits: 8), FITProfile.Component(4, bits: 8)]),
        FITProfile.Field(3, "channel_number", .base(.uint8)),
        FITProfile.Field(4, "data", .base(.byte), array: true),
    ])

    static let m_ant_tx = FITProfile.Message(81, "ant_tx", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "fractional_timestamp", .base(.uint16), scale: 32768, units: "s"),
        FITProfile.Field(1, "mesg_id", .base(.byte)),
        FITProfile.Field(2, "mesg_data", .base(.byte), array: true, components: [FITProfile.Component(3, bits: 8), FITProfile.Component(4, bits: 8), FITProfile.Component(4, bits: 8), FITProfile.Component(4, bits: 8), FITProfile.Component(4, bits: 8), FITProfile.Component(4, bits: 8), FITProfile.Component(4, bits: 8), FITProfile.Component(4, bits: 8), FITProfile.Component(4, bits: 8)]),
        FITProfile.Field(3, "channel_number", .base(.uint8)),
        FITProfile.Field(4, "data", .base(.byte), array: true),
    ])

    static let m_exd_screen_configuration = FITProfile.Message(200, "exd_screen_configuration", [
        FITProfile.Field(0, "screen_index", .base(.uint8)),
        FITProfile.Field(1, "field_count", .base(.uint8)),
        FITProfile.Field(2, "layout", .enumeration(FITGarminTypes.t_exd_layout)),
        FITProfile.Field(3, "screen_enabled", .bool),
    ])

    static let m_exd_data_field_configuration = FITProfile.Message(201, "exd_data_field_configuration", [
        FITProfile.Field(0, "screen_index", .base(.uint8)),
        FITProfile.Field(1, "concept_field", .base(.byte), components: [FITProfile.Component(2, bits: 4), FITProfile.Component(3, bits: 4)]),
        FITProfile.Field(2, "field_id", .base(.uint8)),
        FITProfile.Field(3, "concept_count", .base(.uint8)),
        FITProfile.Field(4, "display_type", .enumeration(FITGarminTypes.t_exd_display_type)),
        FITProfile.Field(5, "title", .base(.string), array: true),
    ])

    static let m_exd_data_concept_configuration = FITProfile.Message(202, "exd_data_concept_configuration", [
        FITProfile.Field(0, "screen_index", .base(.uint8)),
        FITProfile.Field(1, "concept_field", .base(.byte), components: [FITProfile.Component(2, bits: 4), FITProfile.Component(3, bits: 4)]),
        FITProfile.Field(2, "field_id", .base(.uint8)),
        FITProfile.Field(3, "concept_index", .base(.uint8)),
        FITProfile.Field(4, "data_page", .base(.uint8)),
        FITProfile.Field(5, "concept_key", .base(.uint8)),
        FITProfile.Field(6, "scaling", .base(.uint8)),
        FITProfile.Field(8, "data_units", .enumeration(FITGarminTypes.t_exd_data_units)),
        FITProfile.Field(9, "qualifier", .enumeration(FITGarminTypes.t_exd_qualifiers)),
        FITProfile.Field(10, "descriptor", .enumeration(FITGarminTypes.t_exd_descriptors)),
        FITProfile.Field(11, "is_signed", .bool),
    ])

    static let m_dive_summary = FITProfile.Message(268, "dive_summary", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "reference_mesg", .enumeration(FITGarminTypes.t_mesg_num)),
        FITProfile.Field(1, "reference_index", .base(.uint16)),
        FITProfile.Field(2, "avg_depth", .base(.uint32), scale: 1000, units: "m"),
        FITProfile.Field(3, "max_depth", .base(.uint32), scale: 1000, units: "m"),
        FITProfile.Field(4, "surface_interval", .base(.uint32), units: "s"),
        FITProfile.Field(5, "start_cns", .base(.uint8), units: "percent"),
        FITProfile.Field(6, "end_cns", .base(.uint8), units: "percent"),
        FITProfile.Field(7, "start_n2", .base(.uint16), units: "percent"),
        FITProfile.Field(8, "end_n2", .base(.uint16), units: "percent"),
        FITProfile.Field(9, "o2_toxicity", .base(.uint16), units: "OTUs"),
        FITProfile.Field(10, "dive_number", .base(.uint32)),
        FITProfile.Field(11, "bottom_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(12, "avg_pressure_sac", .base(.uint16), scale: 100, units: "bar/min"),
        FITProfile.Field(13, "avg_volume_sac", .base(.uint16), scale: 100, units: "L/min"),
        FITProfile.Field(14, "avg_rmv", .base(.uint16), scale: 100, units: "L/min"),
        FITProfile.Field(15, "descent_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(16, "ascent_time", .base(.uint32), scale: 1000, units: "s"),
        FITProfile.Field(17, "avg_ascent_rate", .base(.sint32), scale: 1000, units: "m/s"),
        FITProfile.Field(22, "avg_descent_rate", .base(.uint32), scale: 1000, units: "m/s"),
        FITProfile.Field(23, "max_ascent_rate", .base(.uint32), scale: 1000, units: "m/s"),
        FITProfile.Field(24, "max_descent_rate", .base(.uint32), scale: 1000, units: "m/s"),
        FITProfile.Field(25, "hang_time", .base(.uint32), scale: 1000, units: "s"),
    ])

    static let m_aad_accel_features = FITProfile.Message(289, "aad_accel_features", [
        FITProfile.Field(253, "timestamp", .dateTime),
        FITProfile.Field(0, "time", .base(.uint16), units: "s"),
        FITProfile.Field(1, "energy_total", .base(.uint32)),
        FITProfile.Field(2, "zero_cross_cnt", .base(.uint16)),
        FITProfile.Field(3, "instance", .base(.uint8)),
        FITProfile.Field(4, "time_above_threshold", .base(.uint16), scale: 25, units: "s"),
    ])

    static let m_hrv = FITProfile.Message(78, "hrv", [
        FITProfile.Field(0, "time", .base(.uint16), array: true, scale: 1000, units: "s"),
    ])

    static let m_beat_intervals = FITProfile.Message(290, "beat_intervals", [
        FITProfile.Field(253, "timestamp", .dateTime),
        FITProfile.Field(0, "timestamp_ms", .base(.uint16), units: "ms"),
        FITProfile.Field(1, "time", .base(.uint16), array: true, units: "ms"),
    ])

    static let m_hrv_status_summary = FITProfile.Message(370, "hrv_status_summary", [
        FITProfile.Field(253, "timestamp", .dateTime),
        FITProfile.Field(0, "weekly_average", .base(.uint16), scale: 128, units: "ms"),
        FITProfile.Field(1, "last_night_average", .base(.uint16), scale: 128, units: "ms"),
        FITProfile.Field(2, "last_night_5_min_high", .base(.uint16), scale: 128, units: "ms"),
        FITProfile.Field(3, "baseline_low_upper", .base(.uint16), scale: 128, units: "ms"),
        FITProfile.Field(4, "baseline_balanced_lower", .base(.uint16), scale: 128, units: "ms"),
        FITProfile.Field(5, "baseline_balanced_upper", .base(.uint16), scale: 128, units: "ms"),
        FITProfile.Field(6, "status", .enumeration(FITGarminTypes.t_hrv_status)),
    ])

    static let m_hrv_value = FITProfile.Message(371, "hrv_value", [
        FITProfile.Field(253, "timestamp", .dateTime),
        FITProfile.Field(0, "value", .base(.uint16), scale: 128, units: "ms"),
    ])

    static let m_raw_bbi = FITProfile.Message(372, "raw_bbi", [
        FITProfile.Field(253, "timestamp", .dateTime),
        FITProfile.Field(0, "timestamp_ms", .base(.uint16), units: "ms"),
        FITProfile.Field(1, "data", .base(.uint16), array: true, components: [FITProfile.Component(2, bits: 14), FITProfile.Component(3, bits: 1), FITProfile.Component(4, bits: 1), FITProfile.Component(2, bits: 14), FITProfile.Component(3, bits: 1), FITProfile.Component(4, bits: 1), FITProfile.Component(2, bits: 14), FITProfile.Component(3, bits: 1), FITProfile.Component(4, bits: 1), FITProfile.Component(2, bits: 14), FITProfile.Component(3, bits: 1), FITProfile.Component(4, bits: 1), FITProfile.Component(2, bits: 14), FITProfile.Component(3, bits: 1), FITProfile.Component(4, bits: 1), FITProfile.Component(2, bits: 14), FITProfile.Component(3, bits: 1), FITProfile.Component(4, bits: 1), FITProfile.Component(2, bits: 14), FITProfile.Component(3, bits: 1), FITProfile.Component(4, bits: 1), FITProfile.Component(2, bits: 14), FITProfile.Component(3, bits: 1), FITProfile.Component(4, bits: 1), FITProfile.Component(2, bits: 14), FITProfile.Component(3, bits: 1), FITProfile.Component(4, bits: 1), FITProfile.Component(2, bits: 14), FITProfile.Component(3, bits: 1), FITProfile.Component(4, bits: 1), FITProfile.Component(2, bits: 14), FITProfile.Component(3, bits: 1), FITProfile.Component(4, bits: 1), FITProfile.Component(2, bits: 14), FITProfile.Component(3, bits: 1), FITProfile.Component(4, bits: 1), FITProfile.Component(2, bits: 14), FITProfile.Component(3, bits: 1), FITProfile.Component(4, bits: 1), FITProfile.Component(2, bits: 14), FITProfile.Component(3, bits: 1), FITProfile.Component(4, bits: 1), FITProfile.Component(2, bits: 14), FITProfile.Component(3, bits: 1), FITProfile.Component(4, bits: 1)]),
        FITProfile.Field(2, "time", .base(.uint16), array: true, units: "ms"),
        FITProfile.Field(3, "quality", .base(.uint8), array: true),
        FITProfile.Field(4, "gap", .base(.uint8), array: true),
    ])

    static let m_respiration_rate = FITProfile.Message(297, "respiration_rate", [
        FITProfile.Field(253, "timestamp", .dateTime),
        FITProfile.Field(0, "respiration_rate", .base(.sint16), scale: 100, units: "breaths/min"),
    ])

    static let m_chrono_shot_session = FITProfile.Message(387, "chrono_shot_session", [
        FITProfile.Field(253, "timestamp", .dateTime),
        FITProfile.Field(0, "min_speed", .base(.uint32), scale: 1000, units: "m/s"),
        FITProfile.Field(1, "max_speed", .base(.uint32), scale: 1000, units: "m/s"),
        FITProfile.Field(2, "avg_speed", .base(.uint32), scale: 1000, units: "m/s"),
        FITProfile.Field(3, "shot_count", .base(.uint16)),
        FITProfile.Field(4, "projectile_type", .enumeration(FITGarminTypes.t_projectile_type)),
        FITProfile.Field(5, "grain_weight", .base(.uint32), scale: 10, units: "gr"),
        FITProfile.Field(6, "standard_deviation", .base(.uint32), scale: 1000, units: "m/s"),
    ])

    static let m_chrono_shot_data = FITProfile.Message(388, "chrono_shot_data", [
        FITProfile.Field(253, "timestamp", .dateTime),
        FITProfile.Field(0, "shot_speed", .base(.uint32), scale: 1000, units: "m/s"),
        FITProfile.Field(1, "shot_num", .base(.uint16)),
    ])

    static let m_tank_update = FITProfile.Message(319, "tank_update", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "sensor", .base(.uint32z)),
        FITProfile.Field(1, "pressure", .base(.uint16), scale: 100, units: "bar"),
    ])

    static let m_tank_summary = FITProfile.Message(323, "tank_summary", [
        FITProfile.Field(253, "timestamp", .dateTime, units: "s"),
        FITProfile.Field(0, "sensor", .base(.uint32z)),
        FITProfile.Field(1, "start_pressure", .base(.uint16), scale: 100, units: "bar"),
        FITProfile.Field(2, "end_pressure", .base(.uint16), scale: 100, units: "bar"),
        FITProfile.Field(3, "volume_used", .base(.uint32), scale: 100, units: "L"),
    ])

    static let m_sleep_assessment = FITProfile.Message(346, "sleep_assessment", [
        FITProfile.Field(0, "combined_awake_score", .base(.uint8)),
        FITProfile.Field(1, "awake_time_score", .base(.uint8)),
        FITProfile.Field(2, "awakenings_count_score", .base(.uint8)),
        FITProfile.Field(3, "deep_sleep_score", .base(.uint8)),
        FITProfile.Field(4, "sleep_duration_score", .base(.uint8)),
        FITProfile.Field(5, "light_sleep_score", .base(.uint8)),
        FITProfile.Field(6, "overall_sleep_score", .base(.uint8)),
        FITProfile.Field(7, "sleep_quality_score", .base(.uint8)),
        FITProfile.Field(8, "sleep_recovery_score", .base(.uint8)),
        FITProfile.Field(9, "rem_sleep_score", .base(.uint8)),
        FITProfile.Field(10, "sleep_restlessness_score", .base(.uint8)),
        FITProfile.Field(11, "awakenings_count", .base(.uint8)),
        FITProfile.Field(14, "interruptions_score", .base(.uint8)),
        FITProfile.Field(15, "average_stress_during_sleep", .base(.uint16), scale: 100),
    ])

    static let m_sleep_disruption_severity_period = FITProfile.Message(470, "sleep_disruption_severity_period", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(253, "timestamp", .dateTime),
        FITProfile.Field(0, "severity", .enumeration(FITGarminTypes.t_sleep_disruption_severity)),
    ])

    static let m_sleep_disruption_overnight_severity = FITProfile.Message(471, "sleep_disruption_overnight_severity", [
        FITProfile.Field(253, "timestamp", .dateTime),
        FITProfile.Field(0, "severity", .enumeration(FITGarminTypes.t_sleep_disruption_severity)),
    ])

    static let m_nap_event = FITProfile.Message(412, "nap_event", [
        FITProfile.Field(254, "message_index", .base(.uint16)),
        FITProfile.Field(253, "timestamp", .dateTime),
        FITProfile.Field(0, "start_time", .dateTime, units: "seconds"),
        FITProfile.Field(1, "start_timezone_offset", .base(.sint16), units: "minutes"),
        FITProfile.Field(2, "end_time", .dateTime, units: "seconds"),
        FITProfile.Field(3, "end_timezone_offset", .base(.sint16), units: "minutes"),
        FITProfile.Field(4, "feedback", .enumeration(FITGarminTypes.t_nap_period_feedback)),
        FITProfile.Field(5, "is_deleted", .bool),
        FITProfile.Field(6, "source", .enumeration(FITGarminTypes.t_nap_source)),
        FITProfile.Field(7, "update_timestamp", .dateTime),
    ])

    static let m_tsb_sonar_message_event = FITProfile.Message(364, "tsb_sonar_message_event", [
        FITProfile.Field(0, "sonar_packet_id", .enumeration(FITGarminTypes.t_sonar_packet_id)),
        FITProfile.Field(21, "diver_location_accuracy", .base(.uint16), units: "degrees"),
        FITProfile.Field(22, "message_type", .enumeration(FITGarminTypes.t_sonar_message_type)),
        FITProfile.Field(23, "message_source", .enumeration(FITGarminTypes.t_sonar_message_source)),
    ])

    static let m_tsb_settings = FITProfile.Message(365, "tsb_settings", [
        FITProfile.Field(0, "tx_enable", .bool),
        FITProfile.Field(1, "proportional_gain", .base(.float32), units: "dB"),
        FITProfile.Field(2, "integral_gain", .base(.float32), units: "dB"),
        FITProfile.Field(3, "fixed_gain", .base(.uint8), units: "dB"),
        FITProfile.Field(4, "rssi_setpoint", .base(.uint32)),
        FITProfile.Field(5, "plt_thresh_mult", .base(.float32)),
        FITProfile.Field(6, "plt_thresh", .base(.uint32)),
        FITProfile.Field(7, "transducer_spacing", .base(.float32), units: "m"),
        FITProfile.Field(8, "calib_accel", .base(.float32), array: true),
        FITProfile.Field(9, "calib_gyro", .base(.float32), array: true),
        FITProfile.Field(10, "calib_mag", .base(.float32), array: true),
        FITProfile.Field(11, "calib_mag_soft_x", .base(.float32), array: true),
        FITProfile.Field(12, "calib_mag_soft_y", .base(.float32), array: true),
        FITProfile.Field(13, "calib_mag_soft_z", .base(.float32), array: true),
        FITProfile.Field(14, "max_tx_duty_cycle", .base(.uint8)),
        FITProfile.Field(15, "tx_chan", .base(.uint8)),
        FITProfile.Field(16, "search_gain", .base(.uint8), units: "dB"),
    ])

    static let m_tsb_diver_config = FITProfile.Message(366, "tsb_diver_config", [
        FITProfile.Field(0, "ant_id", .base(.uint32z)),
        FITProfile.Field(1, "diver_name", .base(.string), array: true),
        FITProfile.Field(2, "t1_tankpod_sw_ver", .base(.uint16), scale: 100),
        FITProfile.Field(3, "location_enabled", .bool),
        FITProfile.Field(4, "messaging_enabled", .bool),
        FITProfile.Field(5, "t1_owner_ant_id", .base(.uint32z)),
    ])

    static let m_skin_temp_overnight = FITProfile.Message(398, "skin_temp_overnight", [
        FITProfile.Field(253, "timestamp", .dateTime),
        FITProfile.Field(0, "local_timestamp", .localDateTime),
        FITProfile.Field(1, "average_deviation", .base(.float32)),
        FITProfile.Field(2, "average_7_day_deviation", .base(.float32)),
        FITProfile.Field(4, "nightly_value", .base(.float32)),
    ])
}
