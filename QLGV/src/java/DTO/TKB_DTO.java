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
public class TKB_DTO {
     private int TKB_ID;
     private String NgayDay;
     private String Mon_id;
     private String BuoiDay;
     private String GV_id;
     
     public TKB_DTO(){}
     public TKB_DTO(int id_tkb,String nd,String bd,String id_mon,String id_gv)
     {
         TKB_ID = id_tkb;
         NgayDay = nd;
         Mon_id = id_mon;
         BuoiDay = bd;
         GV_id = id_gv;
     }

    /**
     * @return the TKB_ID
     */
    public int getTKB_ID() {
        return TKB_ID;
    }

    /**
     * @param TKB_ID the TKB_ID to set
     */
    public void setTKB_ID(int TKB_ID) {
        this.TKB_ID = TKB_ID;
    }

    /**
     * @return the NgayDay
     */
    public String getNgayDay() {
        return NgayDay;
    }

    /**
     * @param NgayDay the NgayDay to set
     */
    public void setNgayDay(String NgayDay) {
        this.NgayDay = NgayDay;
    }

    /**
     * @return the Mon_id
     */
    public String getMon_id() {
        return Mon_id;
    }

    /**
     * @param Mon_id the Mon_id to set
     */
    public void setMon_id(String Mon_id) {
        this.Mon_id = Mon_id;
    }

    /**
     * @return the BuoiDay
     */
    public String getBuoiDay() {
        return BuoiDay;
    }

    /**
     * @param BuoiDay the BuoiDay to set
     */
    public void setBuoiDay(String BuoiDay) {
        this.BuoiDay = BuoiDay;
    }

    /**
     * @return the GV_id
     */
    public String getGV_id() {
        return GV_id;
    }

    /**
     * @param GV_id the GV_id to set
     */
    public void setGV_id(String GV_id) {
        this.GV_id = GV_id;
    }
}
