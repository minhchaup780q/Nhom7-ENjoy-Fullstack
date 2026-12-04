package edu.vn.iuh.fit.authservice.services;

import edu.vn.iuh.fit.authservice.dto.request.EmailDetails;
import edu.vn.iuh.fit.authservice.dto.request.WeeklyParentReportRequest;

public interface EmailService {
    String sendOtpHtmlMail(EmailDetails emailDetails);
    void sendFamilyInviteMail(String recipientEmail, String parentName, String otpCode);
    void sendWeeklyParentReport(WeeklyParentReportRequest request);
}
