Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D8B4606A327
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 11:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SiCRVnDB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FWeVfMnZ1qKgHxMRDAnGkAhb5hC51qJ08rOLkoLm+CE=; b=SiCRVnDBhjOkwqvmQBTcsDAFHV
	rP4Wz8j/Uc3xtnSAsDVGYJoDvnbbwRso/G9ldhdhWuFHj0gj0V1N61dudC4wPARLYd/mKN4AJekd9
	A2B5KFI1LIai2TIVIxjqbUySRjjEqL2/Mca9G9eTiESVg207DAocfSMmGxLOb036eu7q0EvfWrEt+
	kPo4baZXt5KOZ+ydpiDSibKena5abk8lzPtX/+YizDxUIEXFn+9KhyLZPHFddWjbvN+3jYSTelmRN
	7QWUS6Souo+2hJnObx/Vmrlar1UYwLzgFtR+QPf1NBKqLny+ffVOd1iMZtSL6NfAqCB1OCzCJrse2
	PaLz0E5g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchiY-00000004hhH-2eEK;
	Sun, 13 Dec 2026 11:26:14 +0000
Received: from mail-wm1-f44.google.com ([209.85.128.44])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhi-00000004gfB-1VGy
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:24 +0000
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so20517125e9.1
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 03:25:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161120; x=1797765920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aHbE1qEEDOEl0UDcDlz095XZ5fVnAN95pJMqZ28fl+U=;
        b=bpe4vnlV6BBxMs/H2AXD0OhzlDFVF/0IPi/tQjCtuycoiyy4xICa4tW47VOw9iCnR+
         8Xl2VGMp0dw5oXPboTC523cXNnPV13yBtlGk7nmgZk7bzc/VFXrwtCJlYZmclFPiKN39
         2PJ+k1dE9ry3j+ofrNWgtF9vWUr9fCvsFVCK0HxZSnlqw1PUcXP9XneLyTmL5Sbp2lLu
         ndMRFPh2kKz9HUNSFEC8vxWNYEMlbrGpLGfvH82pb41NCXyMynbQZdsGvuLFwzSN91RA
         eX5ac61t36y0yIE1HEu+khuCaDvXXsMui6T+ZuJXRT/7hAaU4mgK/mo0m5qfW5/CxaQ0
         HWIA==
X-Forwarded-Encrypted: i=1; AL+hErFVK2LUrOp3Z+5xADBeJujJyHqigMopHj3NAaLXGa7Aco5uiZNJDRGrXPvo9nuP7MYBW7P912U2/uyZQ1R+@lists.infradead.org
X-Gm-Message-State: APuU4Z97bhozwHV4QxUORGuJ+9BfW+8d2eG9IqBhiXUufaSvprZQ/xrL
	auAVhK3lJe4Am8zRjnIZAh7KedWdpkZzkZPZGD13fB6eBhSAzc37etDn
X-Gm-Gg: AZFdTZeblqMy0D6NzoJvUTpu6odre1uTP6FfCWpPy6y5PwyHAvDbHCiTVIxygjvd00q
	mXRYb5FSuHsh+gfhUOHMxVKHZEzymhtKQzSQqgZCRU92oJ1bQxrLGH5/olBpkfkXDmTmRZSoUwh
	AggL5yyG/ncb6EXIf72FeD5KAQyN4qhgqORiQ5wkabt5m+NDosMy0IsH2noemF6exSLt6O+XUwk
	m9XTznX6qSrKlvaLjsfSuNH5q0oSewkChMC8HeqoetRWedFd+kaMUej8v76xz2sIeikRv3hIqSg
	OrtdT1Yc+A1NHemM2KIXe1UygFoWMXej+o02MM6NeuiuxST6PiAQk5I9qdo9TCvAsJnEmwtWepe
	knhGZ2/y4sx6iRviu0J8hVwWPXmyLQ5UGm0fY3jpQW4xz2YxbNnryGQBT4oLxyp7hX/O4rZbYvL
	xM3W00pUjYWTUnMt9QzPWTRupUxuwHXLM+iaCpkWl7LqX3J44lY93Z8S/Oec88cDhcc4JdnNmhx
	a4hVkANmS7IvBdpBXL/SuXedmrAMEnBl42egPe1tdpt9A+kmTswiW6T93B8+JSWSbcW6h07x7Po
	1bXU7GLPzyxC2zSA7gGPeeZvY4X8DqtbkpW/irVzDZaOU0Gzx4WuB6GCFwwfNHr/Y55tHbowLDU
	Ejvu3Q8CsXPRUh6Q4pmTxXQZP
X-Received: by 2002:a05:600c:294c:b0:4bc:283b:f4ab with SMTP id 5b1f17b1804b1-4bc3199afc5mr66405825e9.18.1797161120394;
        Sun, 13 Dec 2026 03:25:20 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:20 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 10/10] arm64: dts: amlogic: t7: add the USB3 PHY
Date: Sun, 13 Dec 2026 11:25:09 +0000
Message-ID: <20261213112510.961141-11-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032522_464110_C00F1F68 
X-CRM114-Status: GOOD (  10.28  )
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

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index 5e82e736db5c..32e41c14b3ae 100644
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
 			interrupts = <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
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
