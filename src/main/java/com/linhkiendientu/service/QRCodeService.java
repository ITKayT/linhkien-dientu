package com.linhkiendientu.service;

import org.springframework.stereotype.Service;
import java.io.UnsupportedEncodingException;
import java.net. URLEncoder;
import java.nio.charset.StandardCharsets;

@Service
public class QRCodeService {

    // CẤU HÌNH NGÂN HÀNG
    private static final String BANK_BIN = "970436"; 
    private static final String ACCOUNT_NO = "1029395977";
    private static final String ACCOUNT_NAME = "PHAM NGOC TUAN KIET";
    private static final String BANK_NAME = "Vietcombank (VCB)";
    private static final String TEMPLATE = "compact2";

    //Tạo URL QR Code VietQR
    public String generateQRCodeURL(Long amount, String description) {
        try {
            String encodedDescription = URLEncoder.encode(description, StandardCharsets.UTF_8.toString());
            String encodedAccountName = URLEncoder.encode(ACCOUNT_NAME, StandardCharsets. UTF_8.toString());

            // Tạo URL VietQR
            String qrUrl = String.format(
                "https://img.vietqr.io/image/%s-%s-%s.png?amount=%d&addInfo=%s&accountName=%s",
                BANK_BIN,
                ACCOUNT_NO,
                TEMPLATE,
                amount,
                encodedDescription,
                encodedAccountName
            );
            System.out.println("Generated QR URL: " + qrUrl);
            return qrUrl;

        } catch (UnsupportedEncodingException e) {
            System.err.println("Error encoding QR:  " + e.getMessage());
            return null;
        }
    }

//  Tạo nội dung chuyển khoản
    public String generateTransferDescription(String customerName, Integer orderId) {
        // Format: DH001
    	String result = String.format("DH%03d", orderId);
        
        System.out.println("Transfer Description: " + result);
        return result;
    }

    //Lấy thông tin ngân hàng
    public BankInfo getBankInfo() {
        return new BankInfo(BANK_NAME, ACCOUNT_NO, ACCOUNT_NAME, BANK_BIN);
    }

    public static class BankInfo {
        private String bankName;
        private String accountNo;
        private String accountName;
        private String bankBin;

        public BankInfo(String bankName, String accountNo, String accountName, String bankBin) {
            this.bankName = bankName;
            this. accountNo = accountNo;
            this.accountName = accountName;
            this.bankBin = bankBin;
        }

        public String getBankName() { return bankName; }
        public String getAccountNo() { return accountNo; }
        public String getAccountName() { return accountName; }
        public String getBankBin() { return bankBin; }
    }
}