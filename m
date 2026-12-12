Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC79606A31A
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 10:31:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MKRD26US
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t3TVwC/mLf4JQX+Fl1pw+3Q/NBJUuUtJLWaPt8JVkC8=; b=MKRD26USJOCpebroj1K3RJN+eu
	V4+GhIppO49oHXEcxVFD9kcXLcRQ8k7Bb1WadVmEZiVQt4Mk1zTkmwGPN+tOiWKrUS+UuZDb2KIyI
	X0Vz+3B4yWrLhcwDTIQJyctCW9VkAxoAE9N7V82a2oLZsIkvp6RLek+xN7KnY9h4f5QU+IbvPb1tE
	gbaDUufsHf7WkEr0Es7DoOw+bD4QHvbJrTy1gYQ06Zyms5uXVCFdCAkVZBFjxySJgEAPX8ZG4WCaP
	o/Wlhgrf3MUxZi+CZkU+nXLK3tBcC7aoqymTphmF+x+0b4n30RfK1wzSA9/PjK3ytIeUMH6zZEFK4
	0pUszNoQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKOL-00000002qzt-0gsA;
	Sat, 12 Dec 2026 10:31:52 +0000
Received: from mail-wm1-f46.google.com ([209.85.128.46])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNh-00000002qBv-17ME
	for linux-amlogic@lists.infradead.org;
	Sat, 12 Dec 2026 10:31:11 +0000
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc31b98c91so4981275e9.2
        for <linux-amlogic@lists.infradead.org>; Sat, 12 Dec 2026 02:31:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071468; x=1797676268;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DiyG28jlxnTg6elS3Rh/2ByYomoVHIkvL6rvGkjUaqY=;
        b=MEb3XqLA5BoETR9YWLGRSSLBrB+6CEvOkPU3P62y5wEvJpUIWcZLKLfW42Z0jXAECY
         QHN3rO4941VTnSW2vkbHE9W4acJlUAUqO1jS8L22sysfdjyD2kCwfHZSJEPyF1rLpEkC
         KiRdL6kM3rBH1GPekYcKwGxC0OTzm2KNAAc7GYSaySILvjf8/p0GaQ+l1HdCrpDpMWe3
         YUyUDUrqdlo79Ik741sBk6LRDSxClwppniaRbnsVetzTm6DbCsoj7kRDDhN6zTeYNbgH
         UrLeZFf/hcrvG2qkYL0CTIIPQaKGlNI0wjhbItXq7rpaagsVh0tENCli1B+Ye3GrbZn7
         1Izw==
X-Forwarded-Encrypted: i=1; AL+hErFjMKaYr4oxHuxgcURsEbREag94edtDiltHLocudHoqBLJAS0kEJIvmoWKx+/ITHAhDFDBf8o+ySv+QdOlg@lists.infradead.org
X-Gm-Message-State: APuU4Z/ypeKiWTe+gOMSVS9tHnvXzHkcEEDqMVGjAgjBG3y4DcxieYOr
	/FxwIkS9Nv0ligQ9GyEi0H1tpnACiTZ7I6f8sYWbCXSbt745oiOBFEPQ
X-Gm-Gg: AZFdTZef5rg8/QgJSd7X0a1UZU6GXr37fjmXtRNe9rMvJ2FagW1gHbrNFigrk4RseKI
	BZE98l+l2jayV4K4Y9mS6Vh03srNvClD7ETlXcYBj9p1B7RuXMRk41XQbleutKlK1Q6WVselqeV
	5M04c5kcog1AzaCndIjIc8Y5L/q6dYCeA91Q/AY65BbPOS2Mbmn2fMyMhmok2mTTr5wkrNSnJd6
	nwPy+X6fTZOtAkrz97fq5LVZUMFDB04xPfSllo77MKFPwGTGbSCIGTtqLndhvqDMQLWUGw5ijor
	X/FGt3Myh3gVmcl25MAhkCN1H04lrwV3rMT/jK4TkSfsfoqxbWqitHUGg8yDuc++8DSFIHRlaME
	zPpU9JQ0RZHSQ+85hAnz/H1vL6xgGzXX1GERv1E49hlkaQxDvHKfxsp8Zw1oewereLHtHaGwZ0g
	QrBNn/UnjTn2rYK+4sjMrap0sK63AMCJLBTExZY/WphRXvnwoiaKibIc4Fng83mv5FwJmjJSFnO
	eLj9WbYMdr6Zl0Y8zmuVdk7iqFh96g/eFWWxZu9rvz0a2GuAieLhWn/OQdQBVAtH4csylAQqC5R
	SXuZAI9EJD7AYgHk8tRZTN1LLVQQ91Rp5UnsxLj/LkWq1hQfjcys6wOgSqwBL9mEz2P47KxrCY9
	S3xlcKG4WZHocM+Ve6/PrnxgC
X-Received: by 2002:a05:600c:4e48:b0:4bc:1d21:f1cc with SMTP id 5b1f17b1804b1-4bc34d6cb30mr20829225e9.19.1797071467556;
        Sat, 12 Dec 2026 02:31:07 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:07 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 9/9] arm64: dts: amlogic: t7: add the USB3 PHY
Date: Sat, 12 Dec 2026 10:30:55 +0000
Message-ID: <20261212103055.170862-10-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023109_440068_9C80BF90 
X-CRM114-Status: GOOD (  10.35  )
X-Spam-Score: -1.0 (-)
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

The first USB controller of the Amlogic T7 has a USB 3 port, but its
PHY is not described. USB 3 devices on that port connect only at high
speed, and the SuperSpeed root hub stays empty.

The PHY is the USB3 + PCIe combo PHY, used here in USB 3 mode. It runs
from the 100MHz PCIe reference clock.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index 28c98ce13526..1d18db52fbd4 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -4,6 +4,7 @@
  */
 
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/phy/phy.h>
 #include <dt-bindings/power/amlogic,t7-pwrc.h>
 #include "amlogic-t7-reset.h"
 #include <dt-bindings/clock/amlogic,t7-scmi.h>
@@ -267,8 +268,8 @@ usb0: usb@fde00000 {
 			interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
 			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
 			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
-			phys = <&usb2_phy0>;
-			phy-names = "usb2-phy";
+			phys = <&usb2_phy0>, <&usb3_pcie_phy PHY_TYPE_USB3>;
+			phy-names = "usb2-phy", "usb3-phy";
 			usb2-lpm-disable;
 			status = "disabled";
 		};
@@ -672,6 +673,20 @@ usb2_phy1: phy@3e000 {
 				#phy-cells = <0>;
 			};
 
+			usb3_pcie_phy: phy@62000 {
+				compatible = "amlogic,t7-usb3-pcie-phy";
+				reg = <0x0 0x62000 0x0 0x2000>,
+				      <0x0 0x3a080 0x0 0x20>;
+				clocks = <&pcie CLKID_PCIE_PLL>;
+				clock-names = "ref_clk";
+				resets = <&reset RESET_PCIE1_PHY>,
+					 <&reset RESET_PCIE1_APB>;
+				reset-names = "phy", "apb";
+				assigned-clocks = <&pcie CLKID_PCIE_PLL>;
+				assigned-clock-rates = <100000000>;
+				#phy-cells = <1>;
+			};
+
 			uart_a: serial@78000 {
 				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
 				reg = <0x0 0x78000 0x0 0x18>;
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
