package MODEL;

import java.math.BigDecimal;
import java.util.Date;


public class EmprestimoMODEL {
    private int idEmprestimo;
    private int idUsuario;
    private int idLivro;
    private Date dataEmprestimo;
    private Date dataPrevistaDevolucao;
    private Date dataRealDevolucao;
    private BigDecimal multa;
    private String status;
    private String nomeUsuario;
    private String nomeLivro;

    public String getNomeUsuario() { return nomeUsuario; }
    public void setNomeUsuario(String nomeUsuario) { this.nomeUsuario = nomeUsuario; }

    public String getNomeLivro() { return nomeLivro; }
    public void setNomeLivro(String nomeLivro) { this.nomeLivro = nomeLivro; }

    /**
     * @return the idEmprestimo
     */
    public int getIdEmprestimo() {
        return idEmprestimo;
    }

    /**
     * @param idEmprestimo the idEmprestimo to set
     */
    public void setIdEmprestimo(int idEmprestimo) {
        this.idEmprestimo = idEmprestimo;
    }

    /**
     * @return the idUsuario
     */
    public int getIdUsuario() {
        return idUsuario;
    }

    /**
     * @param idUsuario the idUsuario to set
     */
    public void setIdUsuario(int idUsuario) {
        this.idUsuario = idUsuario;
    }

    /**
     * @return the idLivro
     */
    public int getIdLivro() {
        return idLivro;
    }

    /**
     * @param idLivro the idLivro to set
     */
    public void setIdLivro(int idLivro) {
        this.idLivro = idLivro;
    }

    /**
     * @return the dataEmprestimo
     */
    public Date getDataEmprestimo() {
        return dataEmprestimo;
    }

    /**
     * @param dataEmprestimo the dataEmprestimo to set
     */
    public void setDataEmprestimo(Date dataEmprestimo) {
        this.dataEmprestimo = dataEmprestimo;
    }

    /**
     * @return the dataPrevistaDevolucao
     */
    public Date getDataPrevistaDevolucao() {
        return dataPrevistaDevolucao;
    }

    /**
     * @param dataPrevistaDevolucao the dataPrevistaDevolucao to set
     */
    public void setDataPrevistaDevolucao(Date dataPrevistaDevolucao) {
        this.dataPrevistaDevolucao = dataPrevistaDevolucao;
    }

    /**
     * @return the dataRealDevolucao
     */
    public Date getDataRealDevolucao() {
        return dataRealDevolucao;
    }

    /**
     * @param dataRealDevolucao the dataRealDevolucao to set
     */
    public void setDataRealDevolucao(Date dataRealDevolucao) {
        this.dataRealDevolucao = dataRealDevolucao;
    }

    /**
     * @return the multa
     */
    public BigDecimal getMulta() {
        return multa;
    }

    /**
     * @param multa the multa to set
     */
    public void setMulta(BigDecimal multa) {
        this.multa = multa;
    }

    /**
     * @return the status
     */
    public String getStatus() {
        return status;
    }

    /**
     * @param status the status to set
     */
    public void setStatus(String status) {
        this.status = status;
    }
    
    
}
