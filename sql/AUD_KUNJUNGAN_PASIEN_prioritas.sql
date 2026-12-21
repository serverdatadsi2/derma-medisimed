USE [IMMO]
GO

-- 1) Kolom baru di PASIEN (jalankan sekali)
IF COL_LENGTH('dbo.PASIEN', 'PRIORITAS') IS NULL
    ALTER TABLE dbo.PASIEN ADD PRIORITAS bit NOT NULL CONSTRAINT DF_PASIEN_PRIORITAS DEFAULT 0
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

-- 2) SP: parameter baru @PRIORITAS (terakhir, wajib diisi: tanpa default agar pemanggil yang lupa tidak menimpa data)
ALTER PROCEDURE [dbo].[AUD_KUNJUNGAN_PASIEN]
    @KD_PASIEN varchar(20)  ,
    @KD_KELURAHAN nvarchar(20) ,
    @KD_PENDIDIKAN nvarchar(10) ,
    @KD_PEKERJAAN nvarchar(10) ,
    @KD_PERUSAHAAN nvarchar(10) ,
    @NAMAPASIEN varchar(50)  ,
    @TGL_LAHIR datetime ,
    @GOL_DARAH nvarchar(10) ,
    @JENIS_KELAMIN nvarchar(10)  ,
    @STATUS_MARITA nvarchar(10)  ,

    @AGAMA nvarchar(10) ,
    @ALAMAT varchar(150) ,
    @TELEPON varchar(30) ,
    @KD_POS varchar(5) ,
    @NO_ASURANSI varchar(20) ,
    @NO_PENGENAL varchar(50) ,
    @KETERANGAN varchar(1024) ,
    @CATATANMEDIK TEXT ,
    @NAMA_KELUARGA varchar(30) ,
    @TEMPAT_LAHIR varchar(25) ,
    @BAHASA nchar(10) ,
    @SUKU nvarchar(5) ,

    @EMAIL nvarchar(max) ,
    @KD_RESELER nvarchar(20) ,
    @USERRS nvarchar(20) ,
    @TGL_PERIKSA datetime ,
    @NO_TRANSAKSI  nvarchar(20) ,
    @ID_POLIKLINIK nvarchar(20) ,
    @ID_DOKTER nvarchar(20) ,
    @KD_ASAL_CABANG nvarchar(20) ,

    @STATUS_AUD NVARCHAR(1) ,
    @PRIORITAS bit
AS
BEGIN
    SET NOCOUNT ON;
    DECLARE @ERROR_LINE INT;
    DECLARE @ERROR_MESSAGE NVARCHAR(255);
    DECLARE @ERROR_NUMBER INT;
    DECLARE @ERROR_PROCEDURE NVARCHAR(255);
    DECLARE @ERROR_SEVERITY INT;
    DECLARE @ERROR_STATE INT;

    declare @nomor varchar(20)
    declare @i as int
    declare @GENERATE_NOMOR varchar(20)
    declare @GENERATE_TRANSAKSI varchar(20)
    declare @nomor_transaksi  varchar(20)
    declare @thn as varchar(2)
    declare @bln as varchar(2)
    declare @Tgl as varchar(2)

    DECLARE @STATE VARCHAR(10);
    DECLARE @UPDATE SMALLDATETIME;
    SET @UPDATE=GETDATE()
    BEGIN TRY
        BEGIN TRANSACTION
            IF @STATUS_MARITA IS NULL
                BEGIN
                    SET @STATUS_MARITA=' ';
                END
            IF UPPER(@STATUS_AUD) = 'A'
                BEGIN
                    SELECT @KD_PASIEN = KD_PASIEN FROM PASIEN WHERE KD_PASIEN = @KD_PASIEN and KD_ASAL_CABANG=@KD_ASAL_CABANG
                    IF @@ROWCOUNT <> 0
                        BEGIN

                            -- JENIS_KELAMIN=@JENIS_KELAMIN (sebelumnya JENIS_KELAMIN=JENIS_KELAMIN, tidak pernah berubah)
                            UPDATE PASIEN SET KD_KELURAHAN=@KD_KELURAHAN, KD_PENDIDIKAN=@KD_PENDIDIKAN, KD_PEKERJAAN=@KD_PEKERJAAN, KD_PERUSAHAAN=@KD_PERUSAHAAN,
                            NAMAPASIEN=@NAMAPASIEN, TGL_LAHIR=@TGL_LAHIR, GOL_DARAH=@GOL_DARAH, JENIS_KELAMIN=@JENIS_KELAMIN, STATUS_MARITA=@STATUS_MARITA, AGAMA=@AGAMA,
                            ALAMAT=@ALAMAT, TELEPON=@TELEPON, KD_POS=@KD_POS, NO_ASURANSI=@NO_ASURANSI, NO_PENGENAL=@NO_PENGENAL, KETERANGAN=@KETERANGAN, NAMA_KELUARGA=@NAMA_KELUARGA,
                            TEMPAT_LAHIR=@TEMPAT_LAHIR,BAHASA=@BAHASA, SUKU=@SUKU, EMAIL=@EMAIL, KD_RESELER=@KD_RESELER, UPDATERS=@UPDATE, USERRS=@USERRS,CATATANMEDIK=@CATATANMEDIK,
                            PRIORITAS=@PRIORITAS
                            WHERE KD_PASIEN = @KD_PASIEN
                        END
                    ELSE
                        BEGIN

                            EXEC add_Autonumber '01',@KD_ASAL_CABANG, @GENERATE_NOMOR output
                            SET @nomor=rtrim(ltrim(@KD_ASAL_CABANG))+@GENERATE_NOMOR
                            INSERT INTO PASIEN(KD_PASIEN,KD_KELURAHAN,KD_PENDIDIKAN,KD_PEKERJAAN,KD_PERUSAHAAN,
                            NAMAPASIEN,TGL_LAHIR,GOL_DARAH,JENIS_KELAMIN,STATUS_MARITA,AGAMA,
                            ALAMAT,TELEPON,KD_POS,NO_ASURANSI,NO_PENGENAL,KETERANGAN,NAMA_KELUARGA,
                            TEMPAT_LAHIR,BAHASA,SUKU,EMAIL,KD_RESELER,KD_ASAL_CABANG,UPDATERS,USERRS,CATATANMEDIK,PRIORITAS)values
                            (@nomor,@KD_KELURAHAN,@KD_PENDIDIKAN,@KD_PEKERJAAN,@KD_PERUSAHAAN,
                            @NAMAPASIEN,@TGL_LAHIR,@GOL_DARAH,@JENIS_KELAMIN,@STATUS_MARITA,@AGAMA,
                            @ALAMAT,@TELEPON,@KD_POS,@NO_ASURANSI,@NO_PENGENAL,@KETERANGAN,@NAMA_KELUARGA,
                            @TEMPAT_LAHIR,@BAHASA,@SUKU,@EMAIL,@KD_RESELER,@KD_ASAL_CABANG,@UPDATE,@USERRS,@CATATANMEDIK,@PRIORITAS)
                            set @KD_PASIEN=@nomor
                        END

                    --KUNJUNGAN DAN TRANSAKSI
                    SELECT @NO_TRANSAKSI=KPNO_TRANSAKSI FROM KUNJUNGANPASIEN WHERE KPNO_TRANSAKSI=@NO_TRANSAKSI
                    IF @@ROWCOUNT=0
                        BEGIN
                            SET @STATE = 'INSERT'
                            SET @thn =RIGHT(YEAR (@TGL_PERIKSA),2)
                            SET @bln =dbo.formatNomor(MONTH (@TGL_PERIKSA),2)
                            SET @Tgl =LEFT(convert(varchar, @TGL_PERIKSA, 105), 2)
                            set @GENERATE_TRANSAKSI =@KD_ASAL_CABANG+@thn+@bln+@Tgl
                            SELECT @nomor_transaksi = MAX (CAST(RIGHT(KPNO_TRANSAKSI, 3) As bigint)) FROM KUNJUNGANPASIEN  WHERE LEFT(KPNO_TRANSAKSI,9)=@GENERATE_TRANSAKSI
                            IF (@nomor_transaksi IS NULL)
                                BEGIN
                                    SET @nomor_transaksi = @GENERATE_TRANSAKSI+'-'+ '001'
                                END
                            Else
                                BEGIN
                                    SET @i = CAST(RIGHT(@nomor_transaksi, 3) AS bigint) + 1
                                    SET @nomor_transaksi = @GENERATE_TRANSAKSI+'-'+ dbo.formatNomor(@i, 3)
                                END

                            begin
                                insert into KUNJUNGANPASIEN
                                (KPKD_PASIEN, KPTGL_PERIKSA, KD_CUSTOMER, KPNO_TRANSAKSI,KPKD_POLY,KPKD_DOKTER, KD_RESELER, KD_CABANG, UPDATERS, USERRS)
                                values(@KD_PASIEN,@TGL_PERIKSA,@KD_PERUSAHAAN,@nomor_transaksi,@ID_POLIKLINIK,@ID_DOKTER,@KD_RESELER,@KD_ASAL_CABANG,@UPDATE,@USERRS)

                                --insert into TRANSAKSIPASIEN
                                --(FTNO_TRANSAKSI, FTTGL_TRANSAKSI, UPDATERS, USERRS, FKUNCI,KD_RESELER,KD_CABANG)
                                --values(@nomor_transaksi,@TGL_PERIKSA,@UPDATE,@USERRS,0,@KD_RESELER,@KD_ASAL_CABANG)
                            end
                        END
                    ELSE
                        BEGIN
                            SET @STATE = 'UPDATE'
                            UPDATE KUNJUNGANPASIEN SET KPTGL_PERIKSA=@TGL_PERIKSA,KPKD_PASIEN=@KD_PASIEN,KD_CUSTOMER=@KD_PERUSAHAAN,KD_RESELER=@KD_RESELER, KPKD_POLY=@ID_POLIKLINIK,KPKD_DOKTER=@ID_DOKTER,
                            KD_CABANG=@KD_ASAL_CABANG,UPDATERS=@UPDATE,USERRS=@USERRS WHERE KPNO_TRANSAKSI=@NO_TRANSAKSI

                            --UPDATE TRANSAKSIPASIEN SET FTTGL_TRANSAKSI=@TGL_PERIKSA,USERRS=@USERRS,UPDATERS=@UPDATE,KD_RESELER=@KD_RESELER,KD_CABANG=@KD_ASAL_CABANG
                            --WHERE FTNO_TRANSAKSI=@NO_TRANSAKSI
                            SET @nomor_transaksi =@NO_TRANSAKSI
                        END
                END

            ELSE IF UPPER(@STATUS_AUD) = 'D'
                BEGIN
                    SET @STATE = 'DELETE'
                    DELETE FROM TRANSAKSIPASIEN WHERE FTNO_TRANSAKSI = @NO_TRANSAKSI
                    DELETE FROM KUNJUNGANPASIEN WHERE KPNO_TRANSAKSI = @NO_TRANSAKSI
                    DELETE FROM TRANSAKSIPASIEND WHERE FDTNO_TRANSAKSI = @NO_TRANSAKSI
                    DELETE FROM TRANSAKSIBAYARD WHERE FTBNO_TRANSAKSI = @NO_TRANSAKSI
                    DELETE FROM TRANSAKSIDOKTERD WHERE FDDNO_TRANSAKSI = @NO_TRANSAKSI
                    DELETE FROM TRANSAKSIPERAWATD WHERE FDPNO_TRANSAKSI = @NO_TRANSAKSI
                    DELETE FROM TRANSAKSIBCD WHERE FDBCNO_TRANSAKSI = @NO_TRANSAKSI
                END

        COMMIT TRANSACTION

        -- RETURN SELECT
        SELECT 'SUKSES' AS STATUS, @STATE as STATE, @KD_PASIEN as KD_PASIEN,@nomor_transaksi as NOMOR_TRANSAKSI
    END TRY

    BEGIN CATCH
        ROLLBACK TRANSACTION
        SET @ERROR_LINE = ERROR_LINE()
        SET @ERROR_MESSAGE = ERROR_MESSAGE()
        SET @ERROR_NUMBER = ERROR_NUMBER()
        SET @ERROR_PROCEDURE = ERROR_PROCEDURE()
        SET @ERROR_SEVERITY = ERROR_SEVERITY()
        SET @ERROR_STATE = ERROR_STATE()

        SELECT 'GAGAL' AS STATUS, @ERROR_LINE AS ERROR_LINE, @ERROR_MESSAGE AS ERROR_MESSAGE,
        @ERROR_NUMBER AS ERROR_NUMBER, @ERROR_PROCEDURE AS ERROR_PROCEDURE,
        @ERROR_SEVERITY AS ERROR_SEVERITY, @ERROR_STATE AS ERROR_STATE
    END CATCH
END
GO
