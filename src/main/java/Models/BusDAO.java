package Models;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BusDAO {
	public static boolean addBus(Bus bus) {
        String sql = "INSERT INTO buses (bus_number, description) VALUES (?, ?)";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, bus.getBusNumber());
            ps.setString(2, bus.getDescription());
            return ps.executeUpdate() == 1;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public static List<Bus> getAllBuses() {
        List<Bus> list = new ArrayList<>();
        String sql = "SELECT id, bus_number, description FROM buses";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Bus b = new Bus();
                b.setId(rs.getInt("id"));
                b.setBusNumber(rs.getString("bus_number"));
                b.setDescription(rs.getString("description"));
                list.add(b);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public static Bus getBusById(int id) {
        String sql = "SELECT id, bus_number, description FROM buses WHERE id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Bus b = new Bus();
                    b.setId(rs.getInt("id"));
                    b.setBusNumber(rs.getString("bus_number"));
                    b.setDescription(rs.getString("description"));
                    return b;
                }
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return null;
    }
    
    public static boolean updateBus(Bus bus) {
        String sql = "UPDATE buses SET bus_number = ?, description = ? WHERE id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, bus.getBusNumber());
            ps.setString(2, bus.getDescription());
            ps.setInt(3, bus.getId());
            return ps.executeUpdate() == 1;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public static boolean deleteBus(int id) {
        String sql = "DELETE FROM buses WHERE id = ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() == 1;
        } catch (SQLException e) { e.printStackTrace(); }
        return false;
    }
    
    public static List<Bus> searchBuses(String keyword) {
        List<Bus> list = new ArrayList<>();
        String sql = "SELECT DISTINCT b.id, b.bus_number, b.description " +
                     "FROM buses b LEFT JOIN stops s ON b.id = s.bus_id " +
                     "WHERE b.bus_number LIKE ? OR s.stop_name LIKE ?";
        try (Connection c = DBConnection.getConnection();
             PreparedStatement ps = c.prepareStatement(sql)) {
            ps.setString(1, "%" + keyword + "%");
            ps.setString(2, "%" + keyword + "%");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Bus b = new Bus();
                b.setId(rs.getInt("id"));
                b.setBusNumber(rs.getString("bus_number"));
                b.setDescription(rs.getString("description"));
                list.add(b);
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return list;
    }
    
    public static List<Bus> filterBuses(String query) {
        List<Bus> buses = new ArrayList<>();
        String sql = "SELECT * FROM buses WHERE busNumber LIKE ? OR stops LIKE ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            String searchPattern = "%" + query + "%";
            stmt.setString(1, searchPattern);
            stmt.setString(2, searchPattern);

            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                Bus bus = new Bus();
                bus.setId(rs.getInt("id"));
                bus.setBusNumber(rs.getString("busNumber"));
                bus.setDescription(rs.getString("description"));
                buses.add(bus);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return buses;
    }


}
