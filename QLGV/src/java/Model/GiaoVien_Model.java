/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package Model;

import DTO.*;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;

/**
 *
 * @author TiT_TM
 */
public class GiaoVien_Model {
     Database db = new Database();
    Statement stm;
    
    public boolean EditPass(GiaoVien_DTO gv)
    {
        try {
            String delete ="UPDATE db_giaovien SET MatKhau='"+gv.getMatKhau()+"' where ID_GV = '"+gv.getID_GV()+"'";
// "UPDATE db_lop SET Ten_Lop = '"+lop.getTenLop()+"', SiSo='"+lop.getSiSo()+"' where ID_Lop = '"+lop.getLop_ID()+"'";
                db.connect();
            PreparedStatement pst = db.getConn().prepareStatement(delete);
            pst.executeUpdate();
            db.close();
            return true;
        } catch (SQLException e) {
            System.out.print(e.toString());
            return false;
        }
    }
    
    public GiaoVien_DTO login(String username, String password)
    {
        //ArrayList<GiaoVien_DTO> list = new ArrayList<GiaoVien_DTO>();
        GiaoVien_DTO gv = null;
        try
        {
            String sql = "SELECT * FROM db_giaovien WHERE TaiKhoan = '"+username+"' and MatKhau = '"+password+"'";
            db.connect();
            stm = db.getConn().createStatement();
            ResultSet rs = stm.executeQuery(sql);
            if(rs==null)
                return null;
            while(rs.next())
                {
                    int magv = rs.getInt("ID_GV");
                    String tengv = rs.getString("Ten_GV");
                    String sdt = rs.getString("SDT");
                    String diachi = rs.getString("DiaChi");
                    String taikhoan = rs.getString("TaiKhoan");
                    String matkhau = rs.getString("MatKhau");
                    int capdo = Integer.parseInt(rs.getString("CapDo"));
                    gv = new GiaoVien_DTO(magv,tengv,sdt,diachi,taikhoan,matkhau,capdo);
                }
            
        }catch(Exception e){ System.out.print(e);}
        return gv;
    }
    
    
    public ArrayList<GiaoVien_DTO> get_all()
    {
        ArrayList<GiaoVien_DTO> list = new ArrayList<GiaoVien_DTO>();
        try
        {
            String sql = "SELECT * FROM db_giaovien";
            db.connect();
            stm = db.getConn().createStatement();
            ResultSet rs = stm.executeQuery(sql);
            if(rs==null)
                return null;
            else
            {
                while(rs.next())
                {
                    int magv = rs.getInt("ID_GV");
                    String tengv = rs.getString("Ten_GV");
                    String sdt = rs.getString("SDT");
                    String diachi = rs.getString("DiaChi");
                    String taikhoan = rs.getString("TaiKhoan");
                    String matkhau = rs.getString("MatKhau");
                    int capdo = Integer.parseInt(rs.getString("CapDo"));
                    GiaoVien_DTO gv = new GiaoVien_DTO(magv,tengv,sdt,diachi,taikhoan,matkhau,capdo);
                    list.add(gv);
                }
                return list;
            }
        }catch(Exception e){ System.out.print(e);}
        return null;
    }
    
    
    public ArrayList<GiaoVien_DTO> get_by_id(String result)
    {
        ArrayList<GiaoVien_DTO> list = new ArrayList<GiaoVien_DTO>();
        try
        {
            String sql = "SELECT * FROM db_giaovien WHERE ID_GV like  '%"+result+"%' or Ten_GV like '%"+result+"%'";
            db.connect();
            stm = db.getConn().createStatement();
            ResultSet rs = stm.executeQuery(sql);
            if(rs==null)
                return null;
            else
            {
                while(rs.next())
                {
                    int magv = rs.getInt("ID_GV");
                    String tengv = rs.getString("Ten_GV");
                    String sdt = rs.getString("SDT");
                    String diachi = rs.getString("DiaChi");
                    String taikhoan = rs.getString("TaiKhoan");
                    String matkhau = rs.getString("MatKhau");
                    int capdo = Integer.parseInt(rs.getString("CapDo"));
                    GiaoVien_DTO gv = new GiaoVien_DTO(magv,tengv,sdt,diachi,taikhoan,matkhau,capdo);
                    list.add(gv);
                }
                return list;
            }
        }catch(Exception e){ System.out.print(e);}
        return null;
    }
    
    public GiaoVien_DTO select_by_id(String result)
    {
        //ArrayList<GiaoVien_DTO> list = new ArrayList<GiaoVien_DTO>();
        GiaoVien_DTO gv = null;
        try
        {
            String sql = "SELECT * FROM db_giaovien WHERE ID_GV = '"+result+"'";
            db.connect();
            stm = db.getConn().createStatement();
            ResultSet rs = stm.executeQuery(sql);
            if(rs==null)
                return null;
            else
            {
                while(rs.next())
                {
                    int magv = rs.getInt("ID_GV");
                    String tengv = rs.getString("Ten_GV");
                    String sdt = rs.getString("SDT");
                    String diachi = rs.getString("DiaChi");
                    String taikhoan = rs.getString("TaiKhoan");
                    String matkhau = rs.getString("MatKhau");
                    int capdo = Integer.parseInt(rs.getString("CapDo"));
                    gv = new GiaoVien_DTO(magv,tengv,sdt,diachi,taikhoan,matkhau,capdo);
                }
                
            }
        }catch(Exception e){ System.out.print(e);}
        return gv;
    }
    
    public boolean insert(GiaoVien_DTO gv)
    {
        String sql = "insert into db_giaovien(Ten_GV,SDT,DiaChi,TaiKhoan,MatKhau,CapDo)\n" +
"values ('"+gv.getTenGV()+"','"+gv.getSDT()+"','"+gv.getSDT()+"','"+gv.getTaiKhoan()+"','"+gv.getMatKhau()+"',"+gv.getCapDo()+")";
        try {
            db.connect();
            stm = db.getConn().createStatement();
            stm.executeUpdate(sql);
            db.close();
            return true;
        } catch (SQLException e) {
            System.out.println("Error " + e.toString());
        }
        return false;
    }
    
    public boolean Delete(String magv) {
        try {
            String delete = "DELETE FROM db_giaovien WHERE ID_GV='" + magv + "'";
            db.connect();
            PreparedStatement pst = db.getConn().prepareStatement(delete);
            pst.executeUpdate();
            db.close();
            return true;
        } catch (SQLException e) {
            System.out.print(e.toString());
            return false;
        }
    }
    public boolean Update(GiaoVien_DTO gv)
    {
        try {
            String delete ="UPDATE db_mon SET Ten_GV='"+gv.getTenGV()+"',SDT='"+gv.getSDT()+"',DiaChi='"+gv.getDiaChi()+"',TaiKhoan='"+gv.getTaiKhoan()+"',MatKhau='"+gv.getMatKhau()+"',CapDo='"+gv.getCapDo()+"' where ID_GV = '"+gv.getID_GV()+"'";
// "UPDATE db_lop SET Ten_Lop = '"+lop.getTenLop()+"', SiSo='"+lop.getSiSo()+"' where ID_Lop = '"+lop.getLop_ID()+"'";
                db.connect();
            PreparedStatement pst = db.getConn().prepareStatement(delete);
            pst.executeUpdate();
            db.close();
            return true;
        } catch (SQLException e) {
            System.out.print(e.toString());
            return false;
        }
    }
    
    
    
}
