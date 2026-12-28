Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4D32606A31F
	for <linux-amlogic@archiver.kernel.org>; Mon, 28 Dec 2026 12:00:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HjRY7s3M;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CnN/dKG2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Cc:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0XmQlB35vwsrSSTnO3BkTfjGmvPGOiDmSR10DxIR6Ns=; b=HjRY7s3M5iU1B5NsRabpN7B73x
	2aZZ76un0B+b9AQs2T8yCD/3V43XVK0JhhBzRdvF2aCI7b0jNjowLu/RhzcZ0y7pAsgqP+WkFEtg0
	7A8HjNzwJYDKStkgKZTxMjyrdGD32U5Kjw/pokjlNwrgnjR1ZG6feSPnvtGsdU+Ebv7JXZMXda5i3
	mpE+Sxawx8ENrFLs/Yuo87Pl5VA7H6QtDw08+XeUKe88MbEdHLqt67HjQK+ObGqmsABlTxVpQfNpo
	R/jWWWZBldjxrrCN8P61n2CmnlyKxitMvwDTY4uJvQ6LFNa5PffC+PPb0E/dtWFol54KdoC0mJzPC
	GVJjbyjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9P9-00000002A0K-2UzH;
	Mon, 28 Dec 2026 12:00:43 +0000
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi9P2-000000029xZ-0nrH
	for linux-amlogic@lists.infradead.org;
	Mon, 28 Dec 2026 12:00:37 +0000
Received: by mail-wr1-x435.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso2339798f8f.1
        for <linux-amlogic@lists.infradead.org>; Mon, 28 Dec 2026 04:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459234; x=1799064034; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0D1ENTnloys5sTVv0G1+HjjWf15uEjKziKRTlJZkAoI=;
        b=CnN/dKG2VQf8Y01b9PI7kKpSYZ6/d21nYG7h7lrB+rADJPo2ArAARQIO+xosEOp7qa
         eLk7ey01qudswvJ24LQbyIVbVSGw4mpl/PZz/SVm5q7CzIGCOcKOPk8phztGyBPWs94a
         7GyDllCsky4b+6IftZAVWyq7ejhd7/qC0aqxRipJE/H9GxnXR9uE7KCDwY2g1iEMsWpW
         +csp05UyjIQsw+yvDT+xwDFcd/CskhyQ8t73ZujF5unYoEuU0Mj7p1ay8dtg20AxDlut
         7jxor/5KvoyWckvRACNJAzqhGWD8IOOe8mWlg7OKTD+mrf8ydo6KJkEiI6EgEnCt9iSO
         mTcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459234; x=1799064034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0D1ENTnloys5sTVv0G1+HjjWf15uEjKziKRTlJZkAoI=;
        b=pFbfPG/RCXe1wwnqScOngGllUTFCPoAO8HxOmxC6E/kOtzfjXi+ytyw0WWWgEASW6X
         GnHl0pHu3MljYYev4rOVJNm1FvsnpW1Vnv/VPNm7nlBMH3lOqZntZCAZet8Rhhgt/RBx
         wIvnPHWVzS7iC6Gt/rou7c7zwuyJrUQYplp8JXAZXCLYiYz1dX5rKbGc8SIfuXbrUs5F
         Eb5uAC6LweaHqZlcz6ope3X3UHfedKW0MdVDhOjzXxRQhwwMYPs8lWQ8mdhccFYw8l1D
         IvP7JDkfWtqWQfh3X8HPQZJTGNYvMxo0MKvbrZ9HckN+goFGTd9YuSsf8O0OfGkutsMA
         v1Kw==
X-Gm-Message-State: AB4q+uEB4RsSnL4m5ecyIX5iTDIACohxQJVAaOT0M4c3e6PnCRe+XQUs
	xO5vOPZfM5tQtMougfy05O0TgghCIxehy3Eoitp2kVecCR6gIF/gBC1I/Z8eru0r
X-Gm-Gg: AZFdTZfJqGfvTzYcpwF+u+E6V84YUw6B1iv+3SLqScVJ5q4VoZO9ZocFGUzlbs30tTz
	bGOPYLfZIqRu0NMH8pdWxuQ/HjGaEYCEyGlTuI4n4+yZH3bya2QnpwQ5e/MtKyNHqyfWEIjh/SY
	xOfMMKbb7jOyoMhEnVOvXqGZH66UIWOLJHivyJe/YVnybnse9qUAdVgSKqWRBwlVz8VAwgxJkbe
	82xH091RVfCcjqzacopCRLR1cjGgbkdA5wH0vFOJLOPzJsy8VDBrLgWxbk6RRgKj0ey3N1DPni2
	VldTAu5g0RnnVCv7MM0nzQeECfVaXnT+MxAtI4KK86bYbNf/2/AozJ7PGtWPOtUTdr+nXMmddfO
	6kbm6rDMALlS97Lch+WU1+T+FVBYBnY2MBN4hvygc8gtIfl6UrJnf6VWDU2QLxFr6Qy/iDunY9h
	/fQcoEqrWU78VMOkhAbdJuvuAJMyVzRhvpcAmGc7Rl3qJwnP9cnddmS0gYC4d8vNXAsTCx/aayg
	6W7WmndJXb0KlspsXUAzMx52oeUqcWlNcS24xW6Xs3xFyzxTfHEdBiZb1odvlhWpXmoDvj0Ymnl
	baE8b2fyCNqmJ8pUyPcRFU7GOIwyGyH/yXmtte4+dDP0w0J8mWpUccF75cq4y++A547EfRD7RQ=
	=
X-Received: by 2002:a05:6000:41de:b0:4ed:ae18:d4c7 with SMTP id ffacd0b85a97d-4effb797885mr33073946f8f.7.1798459234153;
        Mon, 28 Dec 2026 04:00:34 -0800 (PST)
Received: from cachyos-x8664 ([79.117.201.6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm35667860f8f.45.2026.12.28.04.00.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:00:33 -0800 (PST)
From: Josema <jomadeto@gmail.com>
To: linux-amlogic@lists.infradead.org
Subject: [PATCH 3/3] arm64: dts: amlogic: add Magicsee C400 Plus
Date: Mon, 28 Dec 2026 13:00:30 +0100
Message-ID: <20261228120030.816046-3-jomadeto@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228120030.816046-1-jomadeto@gmail.com>
References: <20261228120030.816046-1-jomadeto@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_040036_247134_F98B9CDA 
X-CRM114-Status: GOOD (  14.24  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add device tree for the Magicsee C400 Plus, an Amlogic S912 (GXM)
based TV box.

- Ethernet uses the internal PHY in RMII mode.
- SDIO WiFi (QCA9377) is limited to 50 MHz; the 100 MHz default in
  the q20x base causes the WiFi to fail on this board.
- The SD card detect GPIO is unreliable (electrical noise on the CD
  signal), so broken-cd is used to poll for card presence instead
  of relying on hotplug detection.
- Bluetooth (QCA9377) is attached to UART_A with RTS/CTS.

Signed-off-by: Josema <jomadeto@gmail.com>
---
 arch/arm64/boot/dts/amlogic/Makefile          |  1 +
 .../amlogic/meson-gxm-magicsee-c400-plus.dts  | 45 +++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts

diff --git a/arch/arm64/boot/dts/amlogic/Makefile b/arch/arm64/boot/dts/amlogic/Makefile
index 369c435f03d8..18feee7a4d68 100644
--- a/arch/arm64/boot/dts/amlogic/Makefile
+++ b/arch/arm64/boot/dts/amlogic/Makefile
@@ -76,6 +76,7 @@ dtb-$(CONFIG_ARCH_MESON) += meson-gxlx-s905l-p271.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxlx-s905l-xiaomi-mibox4.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-gt1-ultimate.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-khadas-vim2.dtb
+dtb-$(CONFIG_ARCH_MESON) += meson-gxm-magicsee-c400-plus.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-mecool-kiii-pro.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-minix-neo-u9h.dtb
 dtb-$(CONFIG_ARCH_MESON) += meson-gxm-nexbox-a1.dtb
diff --git a/arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts b/arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts
new file mode 100644
index 000000000000..02d3e4a41f5d
--- /dev/null
+++ b/arch/arm64/boot/dts/amlogic/meson-gxm-magicsee-c400-plus.dts
@@ -0,0 +1,45 @@
+/dts-v1/;
+
+#include "meson-gxm.dtsi"
+#include "meson-gx-p23x-q20x.dtsi"
+#include <dt-bindings/gpio/gpio.h>
+
+/ {
+	compatible = "magicsee,c400-plus", "amlogic,s912", "amlogic,meson-gxm";
+	model = "Magicsee C400 Plus";
+};
+
+&ethmac {
+	phy-mode = "rmii";
+	phy-handle = <&internal_phy>;
+};
+
+&sd_emmc_a {
+	status = "okay";
+	max-frequency = <50000000>;
+};
+
+&sd_emmc_b {
+	status = "okay";
+	/delete-property/ cd-gpios;
+	/*
+	 * The card-detect GPIO is unreliable on this board (electrical noise
+	 * on the CD signal causes the card to be missed at boot), so poll for
+	 * card presence instead of relying on hotplug detection.
+	 */
+	broken-cd;
+};
+
+&uart_A {
+	status = "okay";
+	pinctrl-0 = <&uart_a_pins>, <&uart_a_cts_rts_pins>;
+	pinctrl-names = "default";
+	uart-has-rtscts;
+
+	bluetooth {
+		compatible = "qcom,qca9377-bt";
+		enable-gpios = <&gpio GPIOX_17 GPIO_ACTIVE_HIGH>;
+		max-speed = <2000000>;
+		clocks = <&wifi32k>;
+	};
+};
-- 
2.98.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
