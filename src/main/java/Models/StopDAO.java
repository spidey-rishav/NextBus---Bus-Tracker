package Models;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StopDAO {

	// ✅ 1. Add Stop
    public static void addStop(Stop stop) {
        String sql = "INSERT INTO stops (bus_id, stop_name, sequence_no, arrival_time, status) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, stop.getBusId());
            ps.setString(2, stop.getStopName());
            ps.setInt(3, stop.getSequenceNo());
            ps.setString(4, stop.getArrivalTime());
            ps.setString(5, stop.getStatus());

            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ✅ 2. Get Stops by Bus ID
    public static List<Stop> getStopsByBusId(int busId) {
        List<Stop> stops = new ArrayList<>();
        String sql = "SELECT * FROM stops WHERE bus_id=? ORDER BY sequence_no ASC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, busId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Stop stop = new Stop();
                stop.setId(rs.getInt("id"));
                stop.setBusId(rs.getInt("bus_id"));
                stop.setStopName(rs.getString("stop_name"));
                stop.setSequenceNo(rs.getInt("sequence_no"));
                stop.setArrivalTime(rs.getString("arrival_time"));
                stop.setStatus(rs.getString("status"));

                stops.add(stop);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return stops;
    }

    // ✅ 3. Get Stop by ID
    public static Stop getStopById(int stopId) {
        Stop stop = null;
        String sql = "SELECT * FROM stops WHERE id=?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, stopId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                stop = new Stop();
                stop.setId(rs.getInt("id"));
                stop.setBusId(rs.getInt("bus_id"));
                stop.setStopName(rs.getString("stop_name"));
                stop.setSequenceNo(rs.getInt("sequence_no"));
                stop.setArrivalTime(rs.getString("arrival_time"));
                stop.setStatus(rs.getString("status"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return stop;
    }

    // ✅ 4. Update Stop (Name, Time, Sequence)
    public static void updateStop(Stop stop) {
        String sql = "UPDATE stops SET stop_name=?, sequence_no=?, arrival_time=? WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, stop.getStopName());
            ps.setInt(2, stop.getSequenceNo());
            ps.setString(3, stop.getArrivalTime());
            ps.setInt(4, stop.getId());

            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ✅ 5. Update Stop Status
    public static void updateStopStatus(int stopId, String status) {
        String sql = "UPDATE stops SET status=? WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, status);
            ps.setInt(2, stopId);

            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    // ✅ 6. Delete Stop
    public static void deleteStop(int stopId) {
        String sql = "DELETE FROM stops WHERE id=?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, stopId);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
