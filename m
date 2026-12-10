Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61708606A33C
	for <linux-amlogic@archiver.kernel.org>; Thu, 10 Dec 2026 14:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1ZMyvqHa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HcAMd69x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+eLAdQKsBfRL3LxHxghnj1e/ov4PPd7lcytI9+oUmlk=; b=1ZMyvqHaRAowcDxk0oPEEpI1xh
	jm2d2n3lQNJOc36EiOKUQePHX4C+UrGqOMwB2B++DusmFseDZhzAKnQQy5wsNaHUtCxNvG1Dk4emc
	BOymwaGc7/V4uSwhA+Z+g1vuSJ6Qy85bk8700xS5sAmr/pSu4OaQHKmkBHSoA+jptR+riviRG6163
	YCMBOXEL3WcN0SRPE9Gik6kGjOitqzpqmNBDkgUdL8XQ3XJLrCA2ckPiDaTZsjDOi4Qt0BPSYoo7K
	tkZz42S6CQME+mDh7RoeLaOGhgjQHoxJ1UdHGkhAcMUgSEv1sdnA7R7P17ZvzWLcHIWChpGTTMEpA
	sEwN69Vg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfbs-0000000FdWn-0rjR;
	Thu, 10 Dec 2026 14:59:04 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfbd-0000000FdCM-2pa5
	for linux-amlogic@lists.infradead.org;
	Thu, 10 Dec 2026 14:58:59 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso8492665e9.3
        for <linux-amlogic@lists.infradead.org>; Thu, 10 Dec 2026 06:58:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796914728; x=1797519528; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y7sVg+wd+O5EcNRSwHgcppV2DgiAWKcMaMH4oUFf9oY=;
        b=HcAMd69x3Ays1OBtKIHEj5v/1XnSehNwafknaZ4CKdy+JfkfxsVzd8tJfBjR2yvMUx
         qr+3qPSNZD/eO6PbE5dM0OdqvBVOZVMIusXoWgt2MamfodScSOS51yryau4ijnlE1CZq
         3pRJHp0Ma6rSzOq5yWzkvuE+Jnjhj4BDDxmfmnvO11dsESBFUx+WCewPu2aT3MXcFPkr
         sEm9VdvxF78wkQEaLr9wyKOb4oBGwRqp4JVTacyCY4UKS3P0y3XF+wXjB0BEFuw8iKf8
         LOhuRrR/Dj9KNQZyEpkZOvu28mmmnLE248ll54Sxt1kKS5ckEE7adoDBj4SPOU3+IARC
         H71A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914728; x=1797519528;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y7sVg+wd+O5EcNRSwHgcppV2DgiAWKcMaMH4oUFf9oY=;
        b=Qv9vyxVMUpR7p9T+ZknA2e40n2KjTYFbD+UyKPD/LSGsqfMln0wy5QEbAexu1O9b9r
         a3HQ/aYtYYJnIgzCMC2fYrCE3hdXepGpW+/2oOsAiq9KTryVA2/H597ekdWx/P2++eMx
         8WfWHgyd5Ese0Q04cNB8AASaxpnesRX3tE+BuWFIPkkxAIUoAXQF3V7EKEn0GNF9FeU4
         8jiIEoXscEu0A5XJfy4LadzklUOx6WkmZwEd0vj7URm6Jhl7kEZxWLqDmbXQspaQYImE
         19uxAZm/C6GrMOay4jZvyju+TSe4Ad5XUuV0Ydx8Vh/L8zHCSXYdLEKx4cS2Wi8cr36z
         4cuw==
X-Forwarded-Encrypted: i=1; AL+hErGCf0zbGX60sR+itWB9PXP26sb2Tid29Og425VwGP7d3TSvpsHVXkC9GZRX0ugkc8jdQHtf3+yz8BkG4hof@lists.infradead.org
X-Gm-Message-State: APuU4Z+SDxQhInCcnoXPpvWn/pE5WHKPsoOPoqNlehq6KNjqCrLJzzQY
	SGLMnYA7h8trfHTpyp0J/9GVBPW2ECRFrVi1+yvI7Fs5eyCR+xYcJEDTgS8Zp9kYifo=
X-Gm-Gg: AZFdTZcN8GuzBgZBZ5MxVh9Gpt5/9LdB3P8qeJaYXK1E9sYMez5J0LJldId2FVG9W8T
	NjVHpll93sPU1qG6L3+w1cTEDZNzekl5ZZdya51+TGV/lqjOUsqt/e+HgpKcEDI8kuiuuEkJEGq
	zNRZQX0khneMlzoCAA+5dLDPPojm4Mni/EgLiuTqLcr4u3Fqr8Y/NxEvpihwZUroY2dZS0sjQBe
	+49XLN5AAG30jZIW1rrWQd5EWkynJf5h2qz7hMIu3WNtB8KwIKasqNsU3zXe0rUHFenFbZExU9a
	WKS4BgwZ5/40cuwDgC08ZoG3y+AqtjRw2g6nguG7H5QXgK9+VA0gM1IJpEl5xCh4HTdGvFghJWD
	vqEVz50QM8fBeqyzW7pQLzOARDkRb41UjeHb1myDl015p+DZXZY4Kp0DcB+JWhyRo/Wdl0dDvdC
	/Vm9WSNFFixKjnPmd4V09P8LhddHZxd7CnzQXAjegungxMjjg7wzeEgpbuQJqR1IOoUO+GoDlOU
	a38D2Hz1tg5sUSRJL7zWkfwO16iCCkTO/RVq6g8r7R5C0bBelgl1WAbbiurlHCDSHwr/rLHzG3O
	BI2d9wm0vG5NUciGv7CKz9pp5ktf26p8c/hyk81U8hE3BJjEOfpc58ottX7hdi4hZe1ToNJZIOD
	3A52tN9jGvPNTnlm4AmwUerpD8Sh55YUirk1o8y+DFLdoWULubjex+8Qd8A==
X-Received: by 2002:a05:600c:1d03:b0:4bc:1cf8:7e26 with SMTP id 5b1f17b1804b1-4bc1cf87f1cmr37777875e9.4.1796914727946;
        Thu, 10 Dec 2026 06:58:47 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm13578901f8f.45.2026.12.10.06.58.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:58:47 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Thu, 10 Dec 2026 15:58:37 +0100
Subject: [PATCH v2 1/3] arm64: dts: amlogic: s7: add the SCMI firmware node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-upstream-s7-clk-dt-v2-1-1b6840d5905d@baylibre.com>
References: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
In-Reply-To: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_065849_991944_BA128E07 
X-CRM114-Status: GOOD (  11.45  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The firmware of the Amlogic S7 SoC family exposes the clocks it owns
over SCMI. Add the SCMI node, its shared memory and a header with the
SCMI clock IDs.

Acked-by: Jerome Brunet <jbrunet@baylibre.com>
Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h | 27 +++++++++++++++++++++
 arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi       | 29 +++++++++++++++++++++++
 2 files changed, 56 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h b/arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h
new file mode 100644
index 000000000000..1e3c8e7c5530
--- /dev/null
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7-scmi-clk.h
@@ -0,0 +1,27 @@
+/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause) */
+/*
+ * Copyright (c) 2026 BayLibre, SAS.
+ */
+
+#ifndef __DTS_AMLOGIC_S7_SCMI_CLK_H
+#define __DTS_AMLOGIC_S7_SCMI_CLK_H
+
+#define CLKID_SCMI_DDR_PHY_OSC			0
+#define CLKID_SCMI_USB1_PLL_OSC			1
+#define CLKID_SCMI_TOP_PLL_OSC			2
+#define CLKID_SCMI_HDMI_PLL_OSC			3
+#define CLKID_SCMI_USB0_PHY_PLL_OSC		4
+#define CLKID_SCMI_USB1_PHY_PLL_OSC		5
+#define CLKID_SCMI_USB0_PLL_OSC			6
+#define CLKID_SCMI_ETH_PLL_OSC			7
+#define CLKID_SCMI_ADC_PLL_OSC			8
+#define CLKID_SCMI_CPU_CLK			9
+#define CLKID_SCMI_DSU_CLK			10
+#define CLKID_SCMI_GP1_PLL			11
+#define CLKID_SCMI_ACLKM			12
+#define CLKID_SCMI_PWM_G			13
+#define CLKID_SCMI_PWM_H			14
+#define CLKID_SCMI_PWM_I			15
+#define CLKID_SCMI_PWM_J			16
+
+#endif /* __DTS_AMLOGIC_S7_SCMI_CLK_H */
diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
index 64440df4f542..69dec312e7d6 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
@@ -8,6 +8,7 @@
 #include <dt-bindings/gpio/gpio.h>
 #include <dt-bindings/pinctrl/amlogic,pinctrl.h>
 #include <dt-bindings/power/amlogic,s7-pwrc.h>
+#include "amlogic-s7-scmi-clk.h"
 
 / {
 	cpus {
@@ -109,6 +110,34 @@ xtal: xtal-clk {
 		#clock-cells = <0>;
 	};
 
+	sram@50f6000 {
+		compatible = "mmio-sram";
+		reg = <0x0 0x050f6000 0x0 0x100>;
+		#address-cells = <1>;
+		#size-cells = <1>;
+		ranges = <0 0x0 0x050f6000 0x100>;
+
+		scmi_shmem: sram@0 {
+			compatible = "arm,scmi-shmem";
+			reg = <0x0 0x100>;
+		};
+	};
+
+	firmware {
+		scmi: scmi {
+			compatible = "arm,scmi-smc";
+			arm,smc-id = <0x820000c1>;
+			shmem = <&scmi_shmem>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			scmi_clk: protocol@14 {
+				reg = <0x14>;
+				#clock-cells = <1>;
+			};
+		};
+	};
+
 	soc {
 		compatible = "simple-bus";
 		#address-cells = <2>;

-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
