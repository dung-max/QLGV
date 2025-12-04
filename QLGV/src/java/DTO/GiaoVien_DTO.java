/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package DTO;

/**
 *
 * @author TiT_TM
 */
public class GiaoVien_DTO {
    private int ID_GV;
    private String TenGV;
    private String SDT;
    private String DiaChi;
    private String TaiKhoan;
    private String MatKhau;
    private int CapDo;
    public GiaoVien_DTO(){}
    public GiaoVien_DTO(int id_gv, String ten,String sdt,String dc,String tk,String mk,int cd)
    {
           ID_GV = id_gv;
          TenGV= ten;
          SDT= sdt;
          DiaChi= dc;
          TaiKhoan= tk;
          MatKhau= mk;
          CapDo= cd;
    }
    /**
     * @return the ID_GV
     */
    public int getID_GV() {
        return ID_GV;
    }

    /**
     * @param ID_GV the ID_GV to set
     */
    public void setID_GV(int ID_GV) {
        this.ID_GV = ID_GV;
    }

    /**
     * @return the TenGV
     */
    public String getTenGV() {
        return TenGV;
    }

    /**
     * @param TenGV the TenGV to set
     */
    public void setTenGV(String TenGV) {
        this.TenGV = TenGV;
    }

    /**
     * @return the SDT
     */
    public String getSDT() {
        return SDT;
    }

    /**
     * @param SDT the SDT to set
     */
    public void setSDT(String SDT) {
        this.SDT = SDT;
    }

    /**
     * @return the DiaChi
     */
    public String getDiaChi() {
        return DiaChi;
    }

    /**
     * @param DiaChi the DiaChi to set
     */
    public void setDiaChi(String DiaChi) {
        this.DiaChi = DiaChi;
    }

    /**
     * @return the TaiKhoan
     */
    public String getTaiKhoan() {
        return TaiKhoan;
    }

    /**
     * @param TaiKhoan the TaiKhoan to set
     */
    public void setTaiKhoan(String TaiKhoan) {
        this.TaiKhoan = TaiKhoan;
    }

    /**
     * @return the MatKhau
     */
    public String getMatKhau() {
        return MatKhau;
    }

    /**
     * @param MatKhau the MatKhau to set
     */
    public void setMatKhau(String MatKhau) {
        this.MatKhau = MatKhau;
    }

    /**
     * @return the CapDo
     */
    public int getCapDo() {
        return CapDo;
    }

    /**
     * @param CapDo the CapDo to set
     */
    public void setCapDo(int CapDo) {
        this.CapDo = CapDo;
    }
}
